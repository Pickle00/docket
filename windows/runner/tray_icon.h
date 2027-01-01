#ifndef RUNNER_TRAY_ICON_H_
#define RUNNER_TRAY_ICON_H_

#include <windows.h>

#include <shellapi.h>

#include <string>

#include "app_name.h"

// Docket's icon next to the clock, with its menu.
class TrayIcon {
 public:
  // What the user picked.
  enum class Action { kNone, kOpen, kDisconnect, kQuit };

  TrayIcon();
  ~TrayIcon();

  TrayIcon(const TrayIcon&) = delete;
  TrayIcon& operator=(const TrayIcon&) = delete;

  // Shows the icon. Its messages go to |window|. Safe to call again.
  void Enable(HWND window);
  void Disable();
  bool enabled() const { return enabled_; }

  // |status| is one line of UTF-8 text, such as "Pixel 9: connected".
  void Update(const std::string& status, bool can_disconnect);

  // Call with every message of the window given to Enable().
  Action HandleMessage(UINT message, WPARAM wparam, LPARAM lparam);

 private:
  void Notify(DWORD command);
  Action ShowMenu();

  bool enabled_ = false;
  bool can_disconnect_ = false;
  std::wstring status_ = APP_NAME_WIDE;
  NOTIFYICONDATA data_ = {};

  // Sent by Windows when the taskbar appears, also after it restarted.
  UINT taskbar_created_ = 0;
};

#endif  // RUNNER_TRAY_ICON_H_
