import 'package:flutter/material.dart';
import '../models/movie.dart';

class MovieProvider extends ChangeNotifier {
  final List<Movie> _movies = [
    Movie(
      id: '1',
      title: 'O Poderoso Chefão',
      genre: 'Crime / Drama',
      year: 1972,
      synopsis: 'A história da família Corleone, uma das mais poderosas famílias da máfia americana, liderada pelo patriarca Vito Corleone.',
      rating: 9.2,
      posterUrl: 'assets/images/posters/movie1.jpg',
      backdropUrl: 'assets/images/backdrops/movie1.jpg',
    ),
    Movie(
      id: '2',
      title: 'Interestelar',
      genre: 'Ficção Científica',
      year: 2014,
      synopsis: 'Um grupo de astronautas viaja por um buraco de minhoca em busca de um novo lar para a humanidade enquanto a Terra se torna inabitável.',
      rating: 8.7,
      posterUrl: 'assets/images/posters/movie2.jpg',
      backdropUrl: 'assets/images/backdrops/movie2.jpg',
    ),
    Movie(
      id: '3',
      title: 'Parasita',
      genre: 'Thriller / Drama',
      year: 2019,
      synopsis: 'A família Kim, que vive na pobreza, se infiltra na rica família Park de forma inesperada e com consequências imprevisíveis.',
      rating: 8.5,
      posterUrl: 'assets/images/posters/movie3.jpg',
      backdropUrl: 'assets/images/backdrops/movie3.jpg',
    ),
    Movie(
      id: '4',
      title: 'Clube da Luta',
      genre: 'Drama / Thriller',
      year: 1999,
      synopsis: 'Um homem insatisfeito com sua vida cria um clube de luta clandestino com um carismático vendedor de sabão.',
      rating: 8.8,
      posterUrl: 'assets/images/posters/movie4.jpg',
      backdropUrl: 'assets/images/backdrops/movie4.jpg',
    ),
    Movie(
      id: '5',
      title: 'Vingadores: Ultimato',
      genre: 'Ação / Aventura',
      year: 2019,
      synopsis: 'Após Thanos eliminar metade dos seres vivos, os Vingadores se reúnem para reverter suas ações e restaurar a ordem no universo.',
      rating: 8.4,
      posterUrl: 'assets/images/posters/movie5.jpg',
      backdropUrl: 'assets/images/backdrops/movie5.jpg',
    ),
  ];

  List<Movie> get movies => List.unmodifiable(_movies);

  List<Movie> get favoriteMovies => _movies.where((m) => m.isFavorite).toList();

  void addMovie(Movie movie) {
    _movies.add(movie);
    notifyListeners();
  }

  void removeMovie(String id) {
    _movies.removeWhere((m) => m.id == id);
    notifyListeners();
  }

  void toggleFavorite(String id) {
    final index = _movies.indexWhere((m) => m.id == id);
    if (index != -1) {
      _movies[index].isFavorite = !_movies[index].isFavorite;
      notifyListeners();
    }
  }

  Movie? getMovieById(String id) {
    try {
      return _movies.firstWhere((m) => m.id == id);
    } catch (_) {
      return null;
    }
  }

  String generateId() {
    return DateTime.now().millisecondsSinceEpoch.toString();
  }
}