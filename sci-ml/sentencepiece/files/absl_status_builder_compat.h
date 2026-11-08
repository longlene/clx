// Compatibility shim for abseil-cpp >= 20260107, which dropped both
// absl::StatusBuilder (absl/status/status_builder.h) and the
// ABSL_RETURN_IF_ERROR macro (absl/status/status_macros.h).
// Provides the minimal API sentencepiece's error paths rely on:
//   * absl::StatusBuilder(code) << "a" << b  -> absl::Status
//   * ABSL_RETURN_IF_ERROR(expr)
#ifndef SENTENCEPIECE_ABSL_STATUS_BUILDER_COMPAT_H_
#define SENTENCEPIECE_ABSL_STATUS_BUILDER_COMPAT_H_

#include <sstream>
#include <string>

#include "absl/base/optimization.h"
#include "absl/status/status.h"

namespace absl {

class StatusBuilder {
 public:
  explicit StatusBuilder(StatusCode code) : code_(code) {}

  template <typename T>
  StatusBuilder& operator<<(const T& value) {
    std::ostringstream oss;
    oss << value;
    message_ += oss.str();
    return *this;
  }

  Status Build() const {
    if (message_.empty()) {
      return code_ == StatusCode::kOk ? OkStatus() : Status(code_, std::string());
    }
    return Status(code_, message_);
  }

  // NOLINTNEXTLINE(google-explicit-constructor)
  operator Status() const { return Build(); }

 private:
  StatusCode code_;
  std::string message_;
};

}  // namespace absl

#define ABSL_RETURN_IF_ERROR(expr)                 \
  do {                                             \
    auto _status_or = (expr);                      \
    if (ABSL_PREDICT_FALSE(!_status_or.ok())) {    \
      return _status_or;                           \
    }                                              \
  } while (false)

#endif  // SENTENCEPIECE_ABSL_STATUS_BUILDER_COMPAT_H_
