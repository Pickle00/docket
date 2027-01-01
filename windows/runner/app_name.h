#ifndef RUNNER_APP_NAME_H_
#define RUNNER_APP_NAME_H_

// What this copy is called. DOCKET_DEV comes from windows/CMakeLists.txt.
#ifdef DOCKET_DEV
#define APP_NAME "Docket Dev"
#define APP_NAME_WIDE L"Docket Dev"
#define APP_MUTEX L"Local\\Docket.Dev.SingleInstance"
#else
#define APP_NAME "Docket"
#define APP_NAME_WIDE L"Docket"
#define APP_MUTEX L"Local\\Docket.SingleInstance"
#endif

#endif  // RUNNER_APP_NAME_H_
