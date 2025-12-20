class Ad {
  final int? id;
  final String title;
  final String description;
  final String? imagePath; // optional image path
  final int duration; // duration in days

  Ad({
    this.id,
    required this.title,
    required this.description,
    this.imagePath,
    required this.duration,
  });

  Map<String, dynamic> toMap() {
    return {
      if (id != null) 'id': id,
      'title': title,
      'description': description,
      'imagePath': imagePath,
      'duration': duration,
    };
  }

  factory Ad.fromMap(Map<String, dynamic> map) {
    return Ad(
      id: map['id'],
      title: map['title'],
      description: map['description'],
      imagePath: map['imagePath'],
      duration: map['duration'],
    );
  }
}
