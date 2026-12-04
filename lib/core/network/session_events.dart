import 'dart:async';

import 'package:mona_biology_app/core/error/failure.dart';

/// قناة بتبلّغ التطبيق إن الجلسة أو الجهاز اتبدلوا.
class SessionEvents {
  final _controller = StreamController<Failure>.broadcast();

  Stream<Failure> get stream => _controller.stream;

  void emit(Failure failure) => _controller.add(failure);

  Future<void> dispose() => _controller.close();
}
