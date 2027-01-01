#include "tray_icon.h"

#include <strsafe.h>

#include "app_name.h"
#include "resource.h"

namespace {

constexpr UINT kTrayMessage = WM_APP + 1;
constexpr UINT kTrayIconId = 1;

enum MenuItem : UINT { kOpenItem = 1, kDisconnectItem, kQuitItem };

std::wstring WideFromUtf8(const std::string& text) {
  const int length = ::MultiByteToWideChar(
      CP_UTF8, 0, text.data(), static_cast<int>(text.size()), nullptr, 0);
  std::wstring wide(length, L'\0');
  ::MultiByteToWideChar(CP_UTF8, 0, text.data(), static_cast<int>(text.size()),
                        wide.data(), length);
  return wide;
}

// A single "&" in a menu underlines the next letter instead of showing.
std::wstring EscapeForMenu(const std::wstring& text) {
  std::wstring escaped;
  for (const wchar_t letter : text) {
    escaped += letter;
    if (letter == L'&') {
      escaped += letter;
    }
  }
  return escaped;
}

}  // namespace

TrayIcon::TrayIcon()
    : taskbar_created_(::RegisterWindowMessage(L"TaskbarCreated")) {}

TrayIcon::~TrayIcon() { Disable(); }

void TrayIcon::Enable(HWND window) {
  if (enabled_) {
    return;
  }
  data_.cbSize = sizeof(data_);
  data_.hWnd = window;
  data_.uID = kTrayIconId;
  data_.uFlags = NIF_MESSAGE | NIF_ICON | NIF_TIP | NIF_SHOWTIP;
  data_.uCallbackMessage = kTrayMessage;
  data_.uVersion = NOTIFYICON_VERSION_4;
  data_.hIcon = static_cast<HICON>(::LoadImage(
      ::GetModuleHandle(nullptr), MAKEINTRESOURCE(IDI_APP_ICON), IMAGE_ICON,
      ::GetSystemMetrics(SM_CXSMICON), ::GetSystemMetrics(SM_CYSMICON),
      LR_SHARED));
  enabled_ = true;
  Notify(NIM_ADD);
}

void TrayIcon::Disable() {
  if (!enabled_) {
    return;
  }
  Notify(NIM_DELETE);
  enabled_ = false;
}

void TrayIcon::Update(const std::string& status, bool can_disconnect) {
  status_ = WideFromUtf8(status);
  can_disconnect_ = can_disconnect;
  Notify(NIM_MODIFY);
}

void TrayIcon::Notify(DWORD command) {
  ::StringCchCopy(data_.szTip, ARRAYSIZE(data_.szTip), status_.c_str());
  ::Shell_NotifyIcon(command, &data_);
  if (command == NIM_ADD) {
    ::Shell_NotifyIcon(NIM_SETVERSION, &data_);
  }
}

TrayIcon::Action TrayIcon::HandleMessage(UINT message, WPARAM wparam,
                                         LPARAM lparam) {
  if (!enabled_) {
    return Action::kNone;
  }
  if (message == taskbar_created_) {
    Notify(NIM_ADD);
    return Action::kNone;
  }
  if (message != kTrayMessage) {
    return Action::kNone;
  }
  switch (LOWORD(lparam)) {
    case NIN_SELECT:
    case NIN_KEYSELECT:
      return Action::kOpen;
    case WM_CONTEXTMENU:
      return ShowMenu();
    default:
      return Action::kNone;
  }
}

TrayIcon::Action TrayIcon::ShowMenu() {
  HMENU menu = ::CreatePopupMenu();
  ::AppendMenu(menu, MF_STRING | MF_GRAYED, 0, EscapeForMenu(status_).c_str());
  ::AppendMenu(menu, MF_SEPARATOR, 0, nullptr);
  ::AppendMenu(menu, MF_STRING, kOpenItem, L"Open " APP_NAME_WIDE);
  if (can_disconnect_) {
    ::AppendMenu(menu, MF_STRING, kDisconnectItem, L"Disconnect");
  }
  ::AppendMenu(menu, MF_STRING, kQuitItem, L"Quit " APP_NAME_WIDE);
  ::SetMenuDefaultItem(menu, kOpenItem, FALSE);

  POINT cursor;
  ::GetCursorPos(&cursor);
  // Without this the menu stays open when the user clicks somewhere else.
  ::SetForegroundWindow(data_.hWnd);
  const UINT picked =
      ::TrackPopupMenu(menu, TPM_RETURNCMD | TPM_NONOTIFY | TPM_RIGHTBUTTON,
                       cursor.x, cursor.y, 0, data_.hWnd, nullptr);
  ::DestroyMenu(menu);
  switch (picked) {
    case kOpenItem:
      return Action::kOpen;
    case kDisconnectItem:
      return Action::kDisconnect;
    case kQuitItem:
      return Action::kQuit;
    default:
      return Action::kNone;
  }
}
