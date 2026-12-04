class Cinema {
  final String title;
  final String description;
  final String imagePath;

  const Cinema({
    required this.title,
    required this.description,
    this.imagePath = '',
  });
}