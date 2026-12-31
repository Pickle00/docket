#include "flutter_window.h"

#include <flutter/standard_method_codec.h>

#include <optional>

#include "flutter/generated_plugin_registrant.h"

namespace {

template <typename T>
T ReadArgument(const flutter::EncodableMap& arguments, const char* name) {
  const auto entry = arguments.find(flutter::EncodableValue(name));
  if (entry != arguments.end()) {
    if (const T* value = std::get_if<T>(&entry->second)) {
      return *value;
    }
  }
  return T{};
}

}  // namespace

FlutterWindow::FlutterWindow(const flutter::DartProject& project,
                             bool start_hidden)
    : start_hidden_(start_hidden), project_(project) {}

FlutterWindow::~FlutterWindow() {}

bool FlutterWindow::OnCreate() {
  if (!Win32Window::OnCreate()) {
    return false;
  }

  RECT frame = GetClientArea();

  // The size here must match the window dimensions to avoid unnecessary surface
  // creation / destruction in the startup path.
  flutter_controller_ = std::make_unique<flutter::FlutterViewController>(
      frame.right - frame.left, frame.bottom - frame.top, project_);
  // Ensure that basic setup of the controller was successful.
  if (!flutter_controller_->engine() || !flutter_controller_->view()) {
    return false;
  }
  RegisterPlugins(flutter_controller_->engine());
  SetChildContent(flutter_controller_->view()->GetNativeWindow());
  SetUpTrayChannel();
  readers_ = std::make_unique<ReaderChannels>(
      flutter_controller_->engine()->messenger(), GetHandle());
  if (start_hidden_) {
    tray_.Enable(GetHandle());
  }

  flutter_controller_->engine()->SetNextFrameCallback([&]() {
    if (!start_hidden_) {
      this->Show();
    }
  });

  // Flutter can complete the first frame before the "show window" callback is
  // registered. The following call ensures a frame is pending to ensure the
  // window is shown. It is a no-op if the first frame hasn't completed yet.
  flutter_controller_->ForceRedraw();

  return true;
}

void FlutterWindow::SetUpTrayChannel() {
  tray_channel_ =
      std::make_unique<flutter::MethodChannel<flutter::EncodableValue>>(
          flutter_controller_->engine()->messenger(), "docket/tray",
          &flutter::StandardMethodCodec::GetInstance());
  tray_channel_->SetMethodCallHandler(
      [this](const flutter::MethodCall<flutter::EncodableValue>& call,
             std::unique_ptr<flutter::MethodResult<flutter::EncodableValue>>
                 result) {
        if (call.method_name() == "isVisible") {
          result->Success(flutter::EncodableValue(shown_ && !minimized_));
          return;
        }
        const auto* arguments =
            std::get_if<flutter::EncodableMap>(call.arguments());
        if (call.method_name() != "update" || !arguments) {
          result->NotImplemented();
          return;
        }
        tray_.Enable(GetHandle());
        tray_.Update(ReadArgument<std::string>(*arguments, "status"),
                     ReadArgument<bool>(*arguments, "canDisconnect"));
        result->Success();
      });
}

void FlutterWindow::ReportVisibility(bool shown, bool minimized) {
  const bool was_visible = shown_ && !minimized_;
  shown_ = shown;
  minimized_ = minimized;
  const bool visible = shown_ && !minimized_;
  if (tray_channel_ && visible != was_visible) {
    tray_channel_->InvokeMethod(
        "visibility", std::make_unique<flutter::EncodableValue>(visible));
  }
}

void FlutterWindow::OnDestroy() {
  tray_.Disable();
  tray_channel_ = nullptr;
  readers_ = nullptr;
  if (flutter_controller_) {
    flutter_controller_ = nullptr;
  }

  Win32Window::OnDestroy();
}

LRESULT
FlutterWindow::MessageHandler(HWND hwnd, UINT const message,
                              WPARAM const wparam,
                              LPARAM const lparam) noexcept {
  // With a tray icon, closing only hides the window so the phone stays
  // connected. This runs before Flutter, which would start to exit.
  if (tray_.enabled() && message == WM_CLOSE) {
    ::ShowWindow(hwnd, SW_HIDE);
    return 0;
  }
  if (message == WM_SHOWWINDOW) {
    ReportVisibility(wparam != FALSE, minimized_);
  } else if (message == WM_SIZE) {
    ReportVisibility(shown_, wparam == SIZE_MINIMIZED);
  }
  if (readers_ && readers_->HandleMessage(message)) {
    return 0;
  }
  switch (tray_.HandleMessage(message, wparam, lparam)) {
    case TrayIcon::Action::kNone:
      break;
    case TrayIcon::Action::kOpen:
      ::ShowWindow(hwnd, ::IsIconic(hwnd) ? SW_RESTORE : SW_SHOW);
      ::SetForegroundWindow(hwnd);
      return 0;
    case TrayIcon::Action::kDisconnect:
      tray_channel_->InvokeMethod("disconnect", nullptr);
      return 0;
    case TrayIcon::Action::kQuit:
      ::DestroyWindow(hwnd);
      return 0;
  }

  // Give Flutter, including plugins, an opportunity to handle window messages.
  if (flutter_controller_) {
    std::optional<LRESULT> result =
        flutter_controller_->HandleTopLevelWindowProc(hwnd, message, wparam,
                                                      lparam);
    if (result) {
      return *result;
    }
  }

  switch (message) {
    case WM_FONTCHANGE:
      flutter_controller_->engine()->ReloadSystemFonts();
      break;
  }

  return Win32Window::MessageHandler(hwnd, message, wparam, lparam);
}
