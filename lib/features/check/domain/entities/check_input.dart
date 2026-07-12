enum CheckInputType { text, screenshot, link, phoneNumber, callLog }

class CheckInput {
  const CheckInput({required this.type, required this.content});

  final CheckInputType type;
  final String content;
}
