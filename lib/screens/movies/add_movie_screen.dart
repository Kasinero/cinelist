import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/movie_provider.dart';
import '../../models/movie.dart';

class AddMovieScreen extends StatefulWidget {
  const AddMovieScreen({super.key});

  @override
  State<AddMovieScreen> createState() => _AddMovieScreenState();
}

class _AddMovieScreenState extends State<AddMovieScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _genreController = TextEditingController();
  final _synopsisController = TextEditingController();
  final _posterUrlController = TextEditingController();
  final _backdropUrlController = TextEditingController();
  double _rating = 7.0;
  int? _selectedYear;

  final List<String> _genres = [
    'Ação', 'Aventura', 'Animação', 'Comédia', 'Crime',
    'Drama', 'Fantasia', 'Ficção Científica', 'Terror',
    'Romance', 'Suspense', 'Thriller',
  ];

  @override
  void dispose() {
    _titleController.dispose();
    _genreController.dispose();
    _synopsisController.dispose();
    _posterUrlController.dispose();
    _backdropUrlController.dispose();
    super.dispose();
  }

  void _onAdd() {
    if (!_formKey.currentState!.validate()) return;

    final provider = context.read<MovieProvider>();
    final movie = Movie(
      id: provider.generateId(),
      title: _titleController.text.trim(),
      genre: _genreController.text.trim(),
      year: _selectedYear!,
      synopsis: _synopsisController.text.trim(),
      rating: _rating,
      posterUrl: _posterUrlController.text.trim(),
      backdropUrl: _backdropUrlController.text.trim(),
    );

    provider.addMovie(movie);

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('"${movie.title}" adicionado com sucesso!'),
        backgroundColor: Colors.green,
      ),
    );

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Adicionar Filme'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 600),
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Título
                  TextFormField(
                    controller: _titleController,
                    style: const TextStyle(color: Colors.white),
                    textCapitalization: TextCapitalization.words,
                    validator: (v) =>
                        v == null || v.trim().isEmpty ? 'Informe o título' : null,
                    decoration: const InputDecoration(
                      labelText: 'Título do Filme',
                      prefixIcon: Icon(Icons.movie_outlined, color: Colors.grey),
                    ),
                  ),
                  const SizedBox(height: 14),
                  // Gênero
                  TextFormField(
                    controller: _genreController,
                    style: const TextStyle(color: Colors.white),
                    validator: (v) =>
                        v == null || v.trim().isEmpty ? 'Informe o gênero' : null,
                    decoration: InputDecoration(
                      labelText: 'Gênero',
                      prefixIcon:
                          const Icon(Icons.category_outlined, color: Colors.grey),
                      suffixIcon: PopupMenuButton<String>(
                        icon: const Icon(Icons.arrow_drop_down, color: Colors.grey),
                        color: const Color(0xFF1E1E1E),
                        onSelected: (value) =>
                            setState(() => _genreController.text = value),
                        itemBuilder: (_) => _genres
                            .map((g) => PopupMenuItem(
                                  value: g,
                                  child: Text(g,
                                      style: const TextStyle(color: Colors.white)),
                                ))
                            .toList(),
                      ),
                    ),
                  ),
                  const SizedBox(height: 14),
                  // Ano — Dropdown 1902-2124
                  DropdownButtonFormField<int>(
                    value: _selectedYear,
                    decoration: const InputDecoration(
                      labelText: 'Ano de Lançamento',
                      prefixIcon: Icon(Icons.calendar_today_outlined,
                          color: Colors.grey),
                    ),
                    dropdownColor: const Color(0xFF1E1E1E),
                    style: const TextStyle(color: Colors.white, fontSize: 16),
                    isExpanded: true,
                    menuMaxHeight: 300,
                    validator: (v) => v == null ? 'Selecione o ano' : null,
                    onChanged: (v) => setState(() => _selectedYear = v),
                    items: List.generate(2124 - 1902 + 1, (i) => 2124 - i)
                        .map((year) => DropdownMenuItem(
                              value: year,
                              child: Text(year.toString()),
                            ))
                        .toList(),
                  ),
                  const SizedBox(height: 14),
                  // Sinopse
                  TextFormField(
                    controller: _synopsisController,
                    style: const TextStyle(color: Colors.white),
                    maxLines: 4,
                    validator: (v) =>
                        v == null || v.trim().isEmpty ? 'Informe a sinopse' : null,
                    decoration: const InputDecoration(
                      labelText: 'Sinopse',
                      prefixIcon:
                          Icon(Icons.description_outlined, color: Colors.grey),
                      alignLabelWithHint: true,
                    ),
                  ),
                  const SizedBox(height: 14),
                  // Poster URL
                  TextFormField(
                    controller: _posterUrlController,
                    style: const TextStyle(color: Colors.white),
                    validator: (v) =>
                        v == null || v.trim().isEmpty ? 'Informe o caminho do poster' : null,
                    decoration: const InputDecoration(
                      labelText: 'Caminho do Poster (3:4)',
                      hintText: 'assets/images/posters/movie.jpg',
                      prefixIcon: Icon(Icons.image_outlined, color: Colors.grey),
                    ),
                  ),
                  const SizedBox(height: 14),
                  // Backdrop URL
                  TextFormField(
                    controller: _backdropUrlController,
                    style: const TextStyle(color: Colors.white),
                    validator: (v) =>
                        v == null || v.trim().isEmpty
                            ? 'Informe o caminho do backdrop'
                            : null,
                    decoration: const InputDecoration(
                      labelText: 'Caminho do Backdrop (16:9)',
                      hintText: 'assets/images/backdrops/movie.jpg',
                      prefixIcon:
                          Icon(Icons.panorama_outlined, color: Colors.grey),
                    ),
                  ),
                  const SizedBox(height: 24),
                  // Avaliação
                  Row(
                    children: [
                      const Icon(Icons.star, color: Colors.amber, size: 20),
                      const SizedBox(width: 8),
                      Text(
                        'Avaliação: ${_rating.toStringAsFixed(1)}',
                        style:
                            const TextStyle(color: Colors.white, fontSize: 15),
                      ),
                    ],
                  ),
                  Slider(
                    value: _rating,
                    min: 0,
                    max: 10,
                    divisions: 100,
                    activeColor: const Color(0xFFE50914),
                    inactiveColor: Colors.grey[800],
                    onChanged: (v) => setState(() => _rating = v),
                  ),
                  const SizedBox(height: 28),
                  ElevatedButton(
                    onPressed: _onAdd,
                    child: const Text('Adicionar Filme'),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}