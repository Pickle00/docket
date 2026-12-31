#include "readers/counter_query.h"

#include <pdhmsg.h>

namespace {

bool IsValid(DWORD status) {
  return status == PDH_CSTATUS_VALID_DATA || status == PDH_CSTATUS_NEW_DATA;
}

}  // namespace

CounterQuery::CounterQuery() {
  if (::PdhOpenQuery(nullptr, 0, &query_) != ERROR_SUCCESS) {
    query_ = nullptr;
  }
}

CounterQuery::~CounterQuery() {
  if (query_) {
    ::PdhCloseQuery(query_);
  }
}

PDH_HCOUNTER CounterQuery::Add(const wchar_t* path) {
  PDH_HCOUNTER counter = nullptr;
  if (!query_ || ::PdhAddEnglishCounter(query_, path, 0, &counter) !=
                     ERROR_SUCCESS) {
    return nullptr;
  }
  return counter;
}

void CounterQuery::Collect() {
  if (query_) {
    ::PdhCollectQueryData(query_);
  }
}

std::optional<double> CounterQuery::Value(PDH_HCOUNTER counter) {
  PDH_FMT_COUNTERVALUE value;
  if (!counter ||
      ::PdhGetFormattedCounterValue(counter, PDH_FMT_DOUBLE | PDH_FMT_NOCAP100,
                                    nullptr, &value) != ERROR_SUCCESS ||
      !IsValid(value.CStatus)) {
    return std::nullopt;
  }
  return value.doubleValue;
}

std::vector<std::pair<std::wstring, double>> CounterQuery::Values(
    PDH_HCOUNTER counter) {
  std::vector<std::pair<std::wstring, double>> values;
  if (!counter) {
    return values;
  }
  DWORD size = 0;
  DWORD count = 0;
  constexpr DWORD kFormat = PDH_FMT_DOUBLE | PDH_FMT_NOCAP100;
  if (::PdhGetFormattedCounterArray(counter, kFormat, &size, &count,
                                    nullptr) !=
      static_cast<PDH_STATUS>(PDH_MORE_DATA)) {
    return values;
  }
  std::vector<BYTE> buffer(size);
  auto* items = reinterpret_cast<PDH_FMT_COUNTERVALUE_ITEM*>(buffer.data());
  if (::PdhGetFormattedCounterArray(counter, kFormat, &size, &count, items) !=
      ERROR_SUCCESS) {
    return values;
  }
  values.reserve(count);
  for (DWORD i = 0; i < count; ++i) {
    if (IsValid(items[i].FmtValue.CStatus)) {
      values.emplace_back(items[i].szName, items[i].FmtValue.doubleValue);
    }
  }
  return values;
}
