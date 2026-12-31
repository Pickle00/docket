#ifndef RUNNER_READERS_COUNTER_QUERY_H_
#define RUNNER_READERS_COUNTER_QUERY_H_

#include <windows.h>

#include <pdh.h>

#include <optional>
#include <string>
#include <utility>
#include <vector>

// A group of Windows performance counters that are read together.
class CounterQuery {
 public:
  CounterQuery();
  ~CounterQuery();

  CounterQuery(const CounterQuery&) = delete;
  CounterQuery& operator=(const CounterQuery&) = delete;

  // Returns null when this PC does not have the counter.
  PDH_HCOUNTER Add(const wchar_t* path);
  void Collect();

  static std::optional<double> Value(PDH_HCOUNTER counter);

  // All instances of a counter whose path has a wildcard.
  static std::vector<std::pair<std::wstring, double>> Values(
      PDH_HCOUNTER counter);

 private:
  PDH_HQUERY query_ = nullptr;
};

#endif  // RUNNER_READERS_COUNTER_QUERY_H_
