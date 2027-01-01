#include "readers/app_registry.h"

#include <shobjidl.h>
#include <wincodec.h>
#include <wrl/client.h>

#include <algorithm>

#include "readers/text.h"

namespace {

using Microsoft::WRL::ComPtr;

constexpr int kIconSide = 128;

std::string ProgramName(const std::wstring& path) {
  if (path == AppRegistry::kSystemSounds) {
    return "System sounds";
  }
  const std::wstring description = ProductDescription(path.c_str());
  if (!description.empty()) {
    return Utf8FromWide(description);
  }
  // The file name without its folder and ending.
  const size_t start = path.find_last_of(L'\\') + 1;
  const size_t end = path.find_last_of(L'.');
  return Utf8FromWide(std::wstring_view(path).substr(
      start, end == std::wstring::npos || end < start ? end : end - start));
}

struct Picture {
  UINT width = 0;
  UINT height = 0;
  std::vector<uint8_t> pixels;  // BGRA, from the top row down.
};

// The icon Explorer shows for the file, with its colors not premultiplied.
std::optional<Picture> ShellIcon(const std::wstring& path) {
  ComPtr<IShellItemImageFactory> item;
  HBITMAP bitmap = nullptr;
  if (FAILED(::SHCreateItemFromParsingName(path.c_str(), nullptr,
                                           IID_PPV_ARGS(&item))) ||
      FAILED(item->GetImage({kIconSide, kIconSide}, SIIGBF_ICONONLY,
                            &bitmap))) {
    return std::nullopt;
  }
  Picture picture;
  BITMAP size = {};
  if (::GetObject(bitmap, sizeof(size), &size)) {
    BITMAPINFO info = {};
    info.bmiHeader.biSize = sizeof(info.bmiHeader);
    info.bmiHeader.biWidth = size.bmWidth;
    info.bmiHeader.biHeight = -size.bmHeight;  // Asks for the top row first.
    info.bmiHeader.biPlanes = 1;
    info.bmiHeader.biBitCount = 32;
    info.bmiHeader.biCompression = BI_RGB;
    picture.pixels.resize(static_cast<size_t>(size.bmWidth) * size.bmHeight * 4);
    HDC screen = ::GetDC(nullptr);
    if (::GetDIBits(screen, bitmap, 0, size.bmHeight, picture.pixels.data(),
                    &info, DIB_RGB_COLORS) == size.bmHeight) {
      picture.width = size.bmWidth;
      picture.height = size.bmHeight;
    }
    ::ReleaseDC(nullptr, screen);
  }
  ::DeleteObject(bitmap);
  if (picture.width == 0) {
    return std::nullopt;
  }

  auto& pixels = picture.pixels;
  bool transparent = false;
  for (size_t i = 3; i < pixels.size(); i += 4) {
    transparent = transparent || pixels[i] != 0;
  }
  for (size_t i = 0; i < pixels.size(); i += 4) {
    const int alpha = pixels[i + 3];
    // Some old icons have no alpha at all, which would make them invisible.
    if (!transparent) {
      pixels[i + 3] = 255;
    } else if (alpha > 0) {
      for (size_t color = i; color < i + 3; ++color) {
        pixels[color] = static_cast<uint8_t>(
            std::min(255, pixels[color] * 255 / alpha));
      }
    }
  }
  return picture;
}

std::vector<uint8_t> EncodePng(Picture& picture) {
  ComPtr<IWICImagingFactory> factory;
  ComPtr<IStream> stream;
  ComPtr<IWICBitmapEncoder> encoder;
  ComPtr<IWICBitmapFrameEncode> frame;
  WICPixelFormatGUID format = GUID_WICPixelFormat32bppBGRA;
  if (FAILED(::CoCreateInstance(CLSID_WICImagingFactory, nullptr,
                                CLSCTX_INPROC_SERVER,
                                IID_PPV_ARGS(&factory))) ||
      FAILED(::CreateStreamOnHGlobal(nullptr, TRUE, &stream)) ||
      FAILED(factory->CreateEncoder(GUID_ContainerFormatPng, nullptr,
                                    &encoder)) ||
      FAILED(encoder->Initialize(stream.Get(), WICBitmapEncoderNoCache)) ||
      FAILED(encoder->CreateNewFrame(&frame, nullptr)) ||
      FAILED(frame->Initialize(nullptr)) ||
      FAILED(frame->SetSize(picture.width, picture.height)) ||
      FAILED(frame->SetPixelFormat(&format)) ||
      !::IsEqualGUID(format, GUID_WICPixelFormat32bppBGRA) ||
      FAILED(frame->WritePixels(picture.height, picture.width * 4,
                                static_cast<UINT>(picture.pixels.size()),
                                picture.pixels.data())) ||
      FAILED(frame->Commit()) || FAILED(encoder->Commit())) {
    return {};
  }
  STATSTG written = {};
  const LARGE_INTEGER start = {};
  if (FAILED(stream->Stat(&written, STATFLAG_NONAME)) ||
      FAILED(stream->Seek(start, STREAM_SEEK_SET, nullptr))) {
    return {};
  }
  std::vector<uint8_t> png(static_cast<size_t>(written.cbSize.QuadPart));
  ULONG read = 0;
  if (FAILED(stream->Read(png.data(), static_cast<ULONG>(png.size()), &read)) ||
      read != png.size()) {
    return {};
  }
  return png;
}

}  // namespace

std::wstring ProgramPath(DWORD process) {
  std::wstring path;
  if (HANDLE handle = ::OpenProcess(PROCESS_QUERY_LIMITED_INFORMATION, FALSE,
                                    process)) {
    wchar_t buffer[MAX_PATH];
    DWORD length = ARRAYSIZE(buffer);
    if (::QueryFullProcessImageName(handle, 0, buffer, &length)) {
      path.assign(buffer, length);
    }
    ::CloseHandle(handle);
  }
  return path;
}

AppRegistry::App* AppRegistry::Find(int id) {
  const int index = id - kFirstId;
  return index < 0 || index >= static_cast<int>(apps_.size()) ? nullptr
                                                              : &apps_[index];
}

int AppRegistry::Register(const std::wstring& path) {
  {
    std::lock_guard<std::mutex> lock(mutex_);
    const auto known = ids_.find(path);
    if (known != ids_.end()) {
      return known->second;
    }
  }
  std::string name = ProgramName(path);
  std::lock_guard<std::mutex> lock(mutex_);
  // Another thread may have been quicker.
  const auto [entry, added] =
      ids_.try_emplace(path, kFirstId + static_cast<int>(apps_.size()));
  if (added) {
    apps_.push_back({path, std::move(name), std::nullopt});
  }
  return entry->second;
}

std::string AppRegistry::Name(int id) {
  std::lock_guard<std::mutex> lock(mutex_);
  const App* app = Find(id);
  return app ? app->name : std::string();
}

void AppRegistry::LoadIcon(int id) {
  std::wstring path;
  {
    std::lock_guard<std::mutex> lock(mutex_);
    const App* app = Find(id);
    if (!app || app->icon) {
      return;
    }
    path = app->path;
  }
  std::vector<uint8_t> png;
  if (auto picture = ShellIcon(path)) {
    png = EncodePng(*picture);
  }
  std::lock_guard<std::mutex> lock(mutex_);
  Find(id)->icon = std::move(png);
}

std::vector<uint8_t> AppRegistry::Icon(int id) {
  std::lock_guard<std::mutex> lock(mutex_);
  const App* app = Find(id);
  return app && app->icon ? *app->icon : std::vector<uint8_t>();
}
