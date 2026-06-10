import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/data/providers.dart';
import '../../../core/models/models.dart';

class AssistantState {
  final List<ChatMessage> messages;
  final bool typing;

  const AssistantState({this.messages = const [], this.typing = false});

  AssistantState copyWith({List<ChatMessage>? messages, bool? typing}) =>
      AssistantState(
        messages: messages ?? this.messages,
        typing: typing ?? this.typing,
      );
}

class AssistantViewModel extends Notifier<AssistantState> {
  int _counter = 0;

  @override
  AssistantState build() => AssistantState(
        messages: [
          ChatMessage(
            id: 'welcome',
            text:
                "Hi! I'm your Nintu assistant. I can answer questions about your uploaded business data — sales, inventory, margins, regions, and more.",
            fromUser: false,
            sentAt: DateTime.now(),
          ),
        ],
      );

  Future<void> send(String text) async {
    final trimmed = text.trim();
    if (trimmed.isEmpty || state.typing) return;
    state = state.copyWith(
      messages: [
        ...state.messages,
        ChatMessage(
          id: 'u${_counter++}',
          text: trimmed,
          fromUser: true,
          sentAt: DateTime.now(),
        ),
      ],
      typing: true,
    );
    // Mock LLM latency. Replace with FastAPI/LangGraph call later.
    await Future<void>.delayed(const Duration(milliseconds: 1200));
    final reply = ref.read(repositoryProvider).assistantReply(trimmed);
    state = state.copyWith(
      messages: [
        ...state.messages,
        ChatMessage(
          id: 'b${_counter++}',
          text: reply,
          fromUser: false,
          sentAt: DateTime.now(),
        ),
      ],
      typing: false,
    );
  }
}

final assistantViewModelProvider =
    NotifierProvider<AssistantViewModel, AssistantState>(AssistantViewModel.new);
