class ChatMessage {
  final String sender;
  final String englishText;
  final String? teluguText;
  final bool isMe;
  bool isTranslated;

  ChatMessage({
    required this.sender,
    required this.englishText,
    this.teluguText,
    required this.isMe,
    this.isTranslated = false,
  });

  bool get canTranslate => teluguText != null;

  String get displayText =>
      isTranslated && teluguText != null ? teluguText! : englishText;
}
