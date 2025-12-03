import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:movio/core/constants/colors.dart';
import 'package:movio/core/constants/textstyles.dart';
import 'package:movio/data/movie_model.dart';
import 'package:movio/presentation/movie_page.dart';


class LargeMovieCard extends StatelessWidget {
  final Movie movie;
  final double height;
  const LargeMovieCard({super.key, required this.movie, this.height = 500});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => MoviePage(movie: movie)),
      ),
      child: Hero(
        tag: 'movie_poster_${movie.name}',
        child: Container(
          key: ValueKey(movie.name),
          width: double.infinity,
          height: height,
          decoration: BoxDecoration(
            image: DecorationImage(
              image: AssetImage(movie.posterUrl),
              fit: BoxFit.fitHeight,
            ),
            color: greyColor900,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Stack(
            alignment: AlignmentGeometry.bottomLeft,
            children: [
              ClipRRect(
                borderRadius: BorderRadiusGeometry.only(
                  bottomLeft: Radius.circular(20),
                  bottomRight: Radius.circular(20),
                ),
                child: SizedBox(
                  height: 65,
                  child: Stack(
                    children: [
                      BackdropFilter(
                        filter: ImageFilter.blur(sigmaY: 50, sigmaX: 50),
                        child: Container(),
                      ),
                      Center(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 13),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(movie.name, style: cardTitleStyle),
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 3,
                                ),
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text(
                                      '45m  |  ${movie.genre}',
                                      style: cardGenreStyle,
                                    ),
                                    Spacer(),
                                    Image.asset('images/imdb.png', height: 15),
                                    SizedBox(width: 4),
                                    Text(
                                      '${movie.rate}.2',
                                      style: imdbRateStyle,
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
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
