import 'package:equatable/equatable.dart';

class InviteResponseEntity extends Equatable {
  final String message;
  final String status;
  final String link;
  final String token;
  final DateTime expiresAt;

  const InviteResponseEntity({
    required this.message,
    required this.status,
    required this.link,
    required this.token,
    required this.expiresAt,
  });

  @override
  List<Object?> get props => [
        message,
        status,
        link,
        token,
        expiresAt,
      ];
}
