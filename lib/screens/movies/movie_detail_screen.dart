import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/movie_provider.dart';

class MovieDetailScreen extends StatelessWidget {
  final String movieId;

  const MovieDetailScreen({super.key, required this.movieId});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<MovieProvider>();
    final movie = provider.getMovieById(movieId);

    if (movie == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Detalhes')),
        body: const Center(
          child: Text('Filme não encontrado.',
              style: TextStyle(color: Colors.grey)),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Detalhes do Filme'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          IconButton(
            icon: Icon(
              movie.isFavorite ? Icons.favorite : Icons.favorite_border,
              color: movie.isFavorite ? const Color(0xFFE50914) : Colors.grey,
            ),
            onPressed: () {
              provider.toggleFavorite(movieId);
              final updated = provider.getMovieById(movieId);
              final msg = updated?.isFavorite == true
                  ? 'Adicionado aos favoritos!'
                  : 'Removido dos favoritos';
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(msg),
                  backgroundColor: updated?.isFavorite == true
                      ? const Color(0xFFE50914)
                      : Colors.grey[800],
                  duration: const Duration(seconds: 2),
                ),
              );
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Backdrop 16:9 — edge-to-edge
            AspectRatio(
              aspectRatio: 16 / 9,
              child: Image.asset(
                movie.backdropUrl,
                width: double.infinity,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => Container(
                  color: const Color(0xFF1E1E1E),
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      Icon(
                        Icons.movie_creation_outlined,
                        size: 80,
                        color: const Color(0xFFE50914).withOpacity(0.4),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            // Conteúdo textual com ConstrainedBox 600px
            Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 600),
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (movie.isFavorite)
                        Container(
                          margin: const EdgeInsets.only(bottom: 12),
                          padding: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(
                            color: const Color(0xFFE50914),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: const Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(Icons.favorite, color: Colors.white, size: 14),
                              SizedBox(width: 4),
                              Text('Favorito',
                                  style: TextStyle(
                                      color: Colors.white, fontSize: 12)),
                            ],
                          ),
                        ),
                      Text(
                        movie.title,
                        style: const TextStyle(
                          fontSize: 26,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: [
                          _Chip(
                              label: movie.genre,
                              icon: Icons.category_outlined),
                          _Chip(
                              label: movie.year.toString(),
                              icon: Icons.calendar_today_outlined),
                          _Chip(
                            label: '⭐ ${movie.rating.toStringAsFixed(1)}',
                            icon: null,
                            color: Colors.amber,
                          ),
                        ],
                      ),
                      const SizedBox(height: 28),
                      const Text(
                        'Sinopse',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        movie.synopsis,
                        style: const TextStyle(
                          color: Colors.grey,
                          fontSize: 15,
                          height: 1.7,
                        ),
                      ),
                      const SizedBox(height: 32),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton.icon(
                          onPressed: () {
                            context
                                .read<MovieProvider>()
                                .toggleFavorite(movieId);
                            final updated = context
                                .read<MovieProvider>()
                                .getMovieById(movieId);
                            final msg = updated?.isFavorite == true
                                ? 'Adicionado aos favoritos!'
                                : 'Removido dos favoritos';
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(msg),
                                backgroundColor: updated?.isFavorite == true
                                    ? const Color(0xFFE50914)
                                    : Colors.grey[800],
                              ),
                            );
                          },
                          icon: Icon(
                            movie.isFavorite
                                ? Icons.favorite
                                : Icons.favorite_border,
                          ),
                          label: Text(
                            movie.isFavorite
                                ? 'Remover dos Favoritos'
                                : 'Adicionar aos Favoritos',
                          ),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: movie.isFavorite
                                ? Colors.grey[800]
                                : const Color(0xFFE50914),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Chip extends StatelessWidget {
  final String label;
  final IconData? icon;
  final Color? color;

  const _Chip({required this.label, this.icon, this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: const Color(0xFF2A2A2A),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 14, color: color ?? Colors.grey),
            const SizedBox(width: 5),
          ],
          Text(
            label,
            style: TextStyle(color: color ?? Colors.grey, fontSize: 13),
          ),
        ],
      ),
    );
  }
}