#ifndef RUNNER_READERS_TEXT_H_
#define RUNNER_READERS_TEXT_H_

#include <string>
#include <string_view>

std::string Utf8FromWide(std::wstring_view text);

// What a program calls itself, such as "Google Chrome". Empty when unknown.
std::wstring ProductDescription(const wchar_t* path);

#endif  // RUNNER_READERS_TEXT_H_
