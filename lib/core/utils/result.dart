/// Result type for handling success and failure cases
sealed class Result<T> {
  const Result();
}

/// Success result with data
class Success<T> extends Result<T> {
  const Success(this.data);
  final T data;
}

/// Failure result with exception
class Failure<T> extends Result<T> {
  const Failure(this.exception, [this.stackTrace]);
  final Exception exception;
  final StackTrace? stackTrace;
}

/// Extension methods for Result
extension ResultExtension<T> on Result<T> {
  /// Check if result is success
  bool get isSuccess => this is Success<T>;

  /// Check if result is failure
  bool get isFailure => this is Failure<T>;

  /// Get data if success, null otherwise
  T? get dataOrNull => this is Success<T> ? (this as Success<T>).data : null;

  /// Get exception if failure, null otherwise
  Exception? get exceptionOrNull => 
      this is Failure<T> ? (this as Failure<T>).exception : null;

  /// Fold result into a single value
  R fold<R>({
    required R Function(T data) onSuccess,
    required R Function(Exception exception) onFailure,
  }) {
    return switch (this) {
      Success(data: final data) => onSuccess(data),
      Failure(exception: final exception) => onFailure(exception),
    };
  }
}
