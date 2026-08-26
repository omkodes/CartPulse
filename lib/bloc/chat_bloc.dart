import 'package:flutter_bloc/flutter_bloc.dart';
import 'chat_event.dart';
import 'chat_state.dart';
import '../models/models.dart';
import '../services/api_service.dart';

class ChatBloc extends Bloc<ChatEvent, ChatState> {
  final String sessionId;

  ChatBloc({required this.sessionId}) : super(const ChatState()) {
    on<SendMessage>(_onSendMessage);
    on<CancelOrder>(_onCancelOrder);
    on<ClearOrder>(_onClearOrder);
    on<OrderPaid>(_onOrderPaid);

    // Initial greeting
    add(const SendMessage('Hello'));
  }

  Future<void> _onSendMessage(
    SendMessage event,
    Emitter<ChatState> emit,
  ) async {
    final newMessages = List<ChatMessage>.from(state.messages);

    if (event.text.toLowerCase() != 'hello' &&
        event.text.toLowerCase() != 'cancel') {
      newMessages.add(ChatMessage(text: event.text, isUser: true));
    }

    emit(state.copyWith(messages: newMessages, isTyping: true));

    try {
      final response = await ApiService.sendMessage(sessionId, event.text);

      final replyText = response['reply'];
      final newState = response['state'];
      OrderSummary? summary;

      if (response['order_summary'] != null) {
        summary = OrderSummary.fromJson(response['order_summary']);
      }

      final isGuardrail = response['is_guardrail'] == true;
      newMessages.add(
        ChatMessage(text: replyText, isUser: false, isGuardrail: isGuardrail),
      );

      emit(
        state.copyWith(
          messages: newMessages,
          isTyping: false,
          conversationState: newState,
          orderSummary: summary ?? state.orderSummary,
        ),
      );
    } catch (e) {
      newMessages.add(
        ChatMessage(
          text: 'Sorry, there was an error connecting to the server.',
          isUser: false,
        ),
      );
      emit(state.copyWith(messages: newMessages, isTyping: false));
    }
  }

  Future<void> _onCancelOrder(
    CancelOrder event,
    Emitter<ChatState> emit,
  ) async {
    add(const SendMessage('Cancel'));
    add(ClearOrder());
  }

  Future<void> _onClearOrder(ClearOrder event, Emitter<ChatState> emit) async {
    emit(
      ChatState(
        messages: state.messages,
        isTyping: state.isTyping,
        conversationState: state.conversationState,
        orderSummary: null,
      ),
    );
  }

  Future<void> _onOrderPaid(OrderPaid event, Emitter<ChatState> emit) async {
    emit(
      ChatState(
        messages: state.messages,
        isTyping: state.isTyping,
        conversationState: 'COMPLETED',
        orderSummary: state.orderSummary,
      ),
    );
  }
}
