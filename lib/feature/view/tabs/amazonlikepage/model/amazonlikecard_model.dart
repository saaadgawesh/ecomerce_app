import 'dart:ui';

class CardData {
  final String title;
  final Color color;
  final String image;
  final bool hasExpansion;
  final List<ExpansionItem>? expansionItems;

  CardData({
    required this.title,
    required this.color,
    required this.image,
    this.hasExpansion = false,
    this.expansionItems,
  });
}

class ExpansionItem {
  final String title;
  final String subtitle;
  final Color color;

  ExpansionItem(this.title, this.subtitle, this.color);
}
