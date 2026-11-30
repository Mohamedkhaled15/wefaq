import '../../../../core/usecases/use_case.dart';
import '../../domain/entities/chat_thread.dart';
import '../../domain/repositories/chat_repository.dart';

class GetChatThreadsUseCase implements NoParamsUseCase<List<ChatThread>> {
  const GetChatThreadsUseCase(this._repository);

  final ChatRepository _repository;

  @override
  Result<List<ChatThread>> call() => _repository.fetchChatThreads();
}
