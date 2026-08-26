import 'package:equatable/equatable.dart';
import '../models/models.dart';

class ChatState extends Equatable {
  final List<ChatMessage> messages;
  final bool isTyping;
  final String conversationState;
  final OrderSummary? orderSummary;

  const ChatState({
    this.messages = const [],
    this.isTyping = false,
    this.conversationState = 'GREETING',
    this.orderSummary,
  });

  ChatState copyWith({
    List<ChatMessage>? messages,
    bool? isTyping,
    String? conversationState,
    OrderSummary? orderSummary,
  }) {
    return ChatState(
      messages: messages ?? this.messages,
      isTyping: isTyping ?? this.isTyping,
      conversationState: conversationState ?? this.conversationState,
      orderSummary: orderSummary ?? this.orderSummary,
    );
  }

  @override
  List<Object?> get props => [
    messages,
    isTyping,
    conversationState,
    orderSummary,
  ];
}
