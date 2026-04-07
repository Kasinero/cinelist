class Movie {
  final String id;
  final String title;
  final String genre;
  final int year;
  final String synopsis;
  final double rating;
  final String posterUrl;
  final String backdropUrl;
  bool isFavorite;

  Movie({
    required this.id,
    required this.title,
    required this.genre,
    required this.year,
    required this.synopsis,
    required this.rating,
    required this.posterUrl,
    required this.backdropUrl,
    this.isFavorite = false,
  });

  Movie copyWith({
    String? id,
    String? title,
    String? genre,
    int? year,
    String? synopsis,
    double? rating,
    String? posterUrl,
    String? backdropUrl,
    bool? isFavorite,
  }) {
    return Movie(
      id: id ?? this.id,
      title: title ?? this.title,
      genre: genre ?? this.genre,
      year: year ?? this.year,
      synopsis: synopsis ?? this.synopsis,
      rating: rating ?? this.rating,
      posterUrl: posterUrl ?? this.posterUrl,
      backdropUrl: backdropUrl ?? this.backdropUrl,
      isFavorite: isFavorite ?? this.isFavorite,
    );
  }
}