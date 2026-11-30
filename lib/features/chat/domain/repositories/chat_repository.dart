import 'package:dartz/dartz.dart';

import '../../../../core/errors/failures.dart';
import '../../domain/entities/chat_thread.dart';

abstract interface class ChatRepository {
  /// Fetches the member inbox (newest conversation first).
  Future<Either<Failure, List<ChatThread>>> fetchChatThreads();
}
