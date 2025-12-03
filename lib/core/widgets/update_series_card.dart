import 'package:flutter/material.dart';
import 'package:movio/core/constants/textstyles.dart';
import 'package:movio/data/movie_model.dart';
import 'package:movio/presentation/movie_page.dart';

class UpdateSeriesCard extends StatelessWidget {
  final Movie series;
  const UpdateSeriesCard({super.key, required this.series});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => MoviePage(movie: series,)),
      ),
      child: Padding(
        key: ValueKey(series.name),
        padding: const EdgeInsets.all(10),
        child: Container(
          width: 300,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            image: DecorationImage(
              image:AssetImage(series.posterUrl),
              fit: BoxFit.fitWidth,
            ),
          ),
          child: Align(
            alignment: Alignment.bottomLeft,
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Row(
                children: [
                  Image.asset('images/imdb.png', height: 13),
                  SizedBox(width: 4),
                  Text('${series.rate}.2', style: imdbRateStyle),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
