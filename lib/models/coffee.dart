class Coffee {
  final String image;
  final String title;
  final String subtitle;
  final String rating;
  final String description;
  final Map<String, double> priceBySize; // S, M, L prices

  Coffee({
    required this.image,
    required this.title,
    required this.subtitle,
    required this.rating,
    required this.description,
    required this.priceBySize,
  });
}
