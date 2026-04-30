class Event {
  final String id;
  final String title;
  final String description;
  final String category;
  final DateTime date;
  final String imageUrl;

  const Event({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.date,
    required this.imageUrl,
  });
}
