import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:movio/core/constants/colors.dart';
import 'package:movio/core/constants/textstyles.dart';
import 'package:movio/data/movie_model.dart';
import 'package:movio/presentation/movie_page.dart';

class SeriesCard extends StatelessWidget {
  final Movie series;
  const SeriesCard({super.key, required this.series});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => MoviePage(movie: series)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(10.0),
        child: Hero(
          tag: 'movie_poster_${series.name}',
          child: Container(
            width: 240,
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage(series.posterUrl),
                fit: BoxFit.fill,
              ),
              color: greyColor900,
              borderRadius: BorderRadius.circular(20),
            ),

            //Series Information bar
            child: Stack(
              alignment: AlignmentGeometry.bottomLeft,
              children: [
                ClipRRect(
                  borderRadius: BorderRadiusGeometry.only(
                    bottomLeft: Radius.circular(20),
                    bottomRight: Radius.circular(20),
                  ),
                  child: SizedBox(
                    height: 40,
                    child: Stack(
                      children: [
                        BackdropFilter(
                          filter: ImageFilter.blur(sigmaY: 100, sigmaX: 100),
                          child: Container(),
                        ),
                        Center(
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 10),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  '45m  |  ${series.genre}',
                                  style: cardGenreStyle,
                                ),
                                Spacer(),
                                Image.asset('images/imdb.png', height: 15),
                                SizedBox(width: 4),
                                Text('${series.rate}.2', style: imdbRateStyle),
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
      ),
    );
  }
}
