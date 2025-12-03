// Movie model
class Movie {
  final String name;
  final String genre;
  final int year;
  final String director;
  final int rate;
  final String posterUrl;

  Movie({
    required this.name,
    required this.genre,
    required this.year,
    required this.director,
    required this.rate,
    required this.posterUrl,
  });
}
