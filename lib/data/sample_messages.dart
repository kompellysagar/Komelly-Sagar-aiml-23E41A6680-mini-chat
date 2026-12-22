import '../models/chat_message.dart';

List<ChatMessage> getSampleMessages() {
  return [
    ChatMessage(
      sender: 'Ravi',
      englishText: 'Good morning!',
      teluguText: 'శుభోదయం!',
      isMe: false,
    ),
    ChatMessage(
      sender: 'Me',
      englishText: 'How are you?',
      teluguText: 'మీరు ఎలా ఉన్నారు?',
      isMe: true,
    ),
    ChatMessage(
      sender: 'Ravi',
      englishText: 'I am fine, thank you.',
      teluguText: 'నేను బాగున్నాను, ధన్యవాదాలు.',
      isMe: false,
    ),
    ChatMessage(
      sender: 'Ravi',
      englishText: 'Are you coming to the meeting?',
      teluguText: 'మీరు సమావేశానికి వస్తున్నారా?',
      isMe: false,
    ),
    ChatMessage(
      sender: 'Me',
      englishText: 'Yes, I will be there at 10.',
      teluguText: 'అవును, నేను 10 గంటలకు అక్కడ ఉంటాను.',
      isMe: true,
    ),
  ];
}
