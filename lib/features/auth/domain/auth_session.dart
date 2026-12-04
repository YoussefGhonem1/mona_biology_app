import 'package:equatable/equatable.dart';

class AuthSession extends Equatable {
  const new({required this.accessToken, required this.studentName});

  final String accessToken;
  final String studentName;

  @override
  List<Object?> get props => [accessToken, studentName];
}
