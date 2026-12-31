#include "readers/text.h"

#include <windows.h>

#include <strsafe.h>

#include <vector>

std::string Utf8FromWide(std::wstring_view text) {
  if (text.empty()) {
    return {};
  }
  const int length =
      ::WideCharToMultiByte(CP_UTF8, 0, text.data(),
                            static_cast<int>(text.size()), nullptr, 0, nullptr,
                            nullptr);
  std::string utf8(length, '\0');
  ::WideCharToMultiByte(CP_UTF8, 0, text.data(), static_cast<int>(text.size()),
                        utf8.data(), length, nullptr, nullptr);
  return utf8;
}

std::wstring ProductDescription(const wchar_t* path) {
  const DWORD size = ::GetFileVersionInfoSize(path, nullptr);
  std::vector<BYTE> data(size);
  struct Language {
    WORD language;
    WORD code_page;
  }* languages = nullptr;
  UINT length = 0;
  if (size == 0 || !::GetFileVersionInfo(path, 0, size, data.data()) ||
      !::VerQueryValue(data.data(), L"\\VarFileInfo\\Translation",
                       reinterpret_cast<void**>(&languages), &length) ||
      length < sizeof(Language)) {
    return {};
  }
  wchar_t key[64];
  ::StringCchPrintf(key, ARRAYSIZE(key),
                    L"\\StringFileInfo\\%04x%04x\\FileDescription",
                    languages->language, languages->code_page);
  wchar_t* description = nullptr;
  if (!::VerQueryValue(data.data(), key,
                       reinterpret_cast<void**>(&description), &length) ||
      length == 0) {
    return {};
  }
  return description;
}
