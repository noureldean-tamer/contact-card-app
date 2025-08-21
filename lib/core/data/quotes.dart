class QuotesData {
  static const List<String> quotes = [
    "🌟التفاصيل بتصنع الذكريات",
    "🎉اللحظة الحلوة مش صدفة" ,
    "📖الفكرة بتتحول لحكاية",
    "🤝إنت تستمتع.. وإحنا نهتم",
    "🕰️الإيفينت بيخلص والحكاية بتفضل",
    "👏من الفكرة للتصفيق.. خطوة",
  ];

  static String randomQuote() {
    final copy = List<String>.from(quotes); // نسخة قابلة للتعديل
    copy.shuffle();
    return copy.first;
  }
}
