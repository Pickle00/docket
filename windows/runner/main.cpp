#include <flutter/dart_project.h>
#include <flutter/flutter_view_controller.h>
#include <windows.h>

#include <algorithm>

#include "app_name.h"
#include "flutter_window.h"
#include "utils.h"

namespace {

// Passed by the "Start with Windows" entry. Must match startup_service.dart.
constexpr char kStartupArgument[] = "--startup";

// Brings the window of the copy that is already running to the front.
void ShowRunningCopy() {
  HWND window = ::FindWindow(L"FLUTTER_RUNNER_WIN32_WINDOW", APP_NAME_WIDE);
  if (!window) {
    return;
  }
  ::ShowWindow(window, ::IsIconic(window) ? SW_RESTORE : SW_SHOW);
  ::SetForegroundWindow(window);
}

}  // namespace

int APIENTRY wWinMain(_In_ HINSTANCE instance, _In_opt_ HINSTANCE prev,
                      _In_ wchar_t *command_line, _In_ int show_command) {
  // Attach to console when present (e.g., 'flutter run') or create a
  // new console when running with a debugger.
  if (!::AttachConsole(ATTACH_PARENT_PROCESS) && ::IsDebuggerPresent()) {
    CreateAndAttachConsole();
  }

  std::vector<std::string> command_line_arguments =
      GetCommandLineArguments();
  const bool started_by_windows =
      std::find(command_line_arguments.begin(), command_line_arguments.end(),
                kStartupArgument) != command_line_arguments.end();

  // Two copies would fight over the phone. Debug builds are exempt, because
  // one of them can act as the phone.
#ifndef _DEBUG
  ::CreateMutex(nullptr, FALSE, APP_MUTEX);
  if (::GetLastError() == ERROR_ALREADY_EXISTS) {
    if (!started_by_windows) {
      ShowRunningCopy();
    }
    return EXIT_SUCCESS;
  }
#endif

  // Initialize COM, so that it is available for use in the library and/or
  // plugins.
  ::CoInitializeEx(nullptr, COINIT_APARTMENTTHREADED);

  flutter::DartProject project(L"data");

  project.set_dart_entrypoint_arguments(std::move(command_line_arguments));

  FlutterWindow window(project, started_by_windows);
  Win32Window::Point origin(10, 10);
  // Just large enough for what the window shows.
  Win32Window::Size size(720, 560);
  if (!window.Create(APP_NAME_WIDE, origin, size)) {
    return EXIT_FAILURE;
  }
  window.SetQuitOnClose(true);

  ::MSG msg;
  while (::GetMessage(&msg, nullptr, 0, 0)) {
    ::TranslateMessage(&msg);
    ::DispatchMessage(&msg);
  }

  ::CoUninitialize();
  return EXIT_SUCCESS;
}
