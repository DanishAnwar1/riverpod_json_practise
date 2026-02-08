class AlbumModel {
  final int id;
  final int userId;
  final String title;
  final String body;

  AlbumModel({
    required this.id,
    required this.userId,
    required this.title,
    required this.body,
  });

  factory AlbumModel.fromJson(Map<String, dynamic> json) {
    return AlbumModel(
      id: json["id"],
      userId: json["userId"],
      title: json["title"],
      body: json["body"],
    );
  }
}
