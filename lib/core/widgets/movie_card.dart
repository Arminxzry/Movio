import 'package:flutter/material.dart';
import 'package:movio/core/constants/colors.dart';
import 'package:movio/core/constants/textstyles.dart';
import 'package:movio/presentation/movie_page.dart';
import '../../data/movie_model.dart';

class MovieCard extends StatelessWidget {
  final Movie movie;

  const MovieCard({super.key, required this.movie});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: GestureDetector(
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => MoviePage(movie: movie)),
        ),
        child: Container(
          key: ValueKey(movie.name),
          padding: EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: blackColor,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: Colors.white.withValues(alpha: 0.2),
              width: 0.5,
            ),
          ),
          child: Column(
            children: [
              //Movie Title and Rating
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 5),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        movie.name,
                        style: movieNamestyle,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    Align(
                      alignment: Alignment.topRight,
                      child: Image.asset('images/imdb.png', height: 15),
                    ),
                    const SizedBox(width: 5),
                    Text('${movie.rate}.2', style: movieRatestyle),
                  ],
                ),
              ),
              //Movie Director
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 5),
                child: Align(
                  alignment: Alignment.topLeft,
                  child: Text(movie.director, style: movieDirectorstyle),
                ),
              ),
              //Movie Poster
              const SizedBox(height: 10),
              ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: SizedBox(
                  height: 498,
                  width: double.infinity,
                  child: Hero(
                    tag: 'movie_poster_${movie.name}',
                    child: Image.asset(
                      movie.posterUrl,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) => Container(
                        color: Colors.black12,
                        alignment: Alignment.center,
                        child: const Icon(
                          Icons.broken_image,
                          color: Colors.grey,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
