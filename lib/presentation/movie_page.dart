import 'package:eva_icons_flutter/eva_icons_flutter.dart';
import 'package:flutter/material.dart';
import 'package:movio/core/constants/colors.dart';
import 'package:movio/core/constants/textstyles.dart';
import 'package:movio/core/widgets/like_button.dart';
import 'package:movio/core/widgets/movie_property_container.dart';
import 'package:movio/data/movie_model.dart';

class MoviePage extends StatelessWidget {
  final Movie movie;
  const MoviePage({super.key, required this.movie});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: blackColor,
      body: CustomScrollView(
        physics: BouncingScrollPhysics(),
        slivers: [
          /*
          //Movie poster
          */
          SliverAppBar(
            leadingWidth: 80,
            leading: GestureDetector(
              onTap: () => Navigator.pop(context),
              child: Container(
                decoration: BoxDecoration(
                  color: blackColor.withAlpha(155),
                  shape: BoxShape.circle,
                ),
                child: Icon(EvaIcons.close, color: Colors.white, size: 30),
              ),
            ),
            expandedHeight: 600,
            automaticallyImplyLeading: false,
            flexibleSpace: FlexibleSpaceBar(
              background: Hero(
                tag: 'movie_poster_${movie.name}',
                child: Image.asset(movie.posterUrl, fit: BoxFit.cover),
              ),
            ),
          ),
          /*
          //Movie Information
          */
          SliverToBoxAdapter(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 30),
              decoration: BoxDecoration(
                color: blackColor,
                boxShadow: [
                  BoxShadow(
                    color: blackColor,
                    blurRadius: 70,
                    spreadRadius: 80,
                  ),
                ],
              ),
              child: Column(
                children: [
                  // Row No.1
                  Row(
                    children: [
                      //Movie title & Director
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Text(movie.name, style: moviepageNameStyle),
                          Padding(
                            padding: const EdgeInsets.only(left: 2),
                            child: Text(
                              movie.director,
                              style: moviepageDirectorStyle,
                            ),
                          ),
                        ],
                      ),
                      //Movie rate
                      Spacer(),
                      MoviePropertyContainer(
                        child: Text(
                          "${movie.rate}.2/10",
                          style: moviepageRateStyle,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 15),
                  // Row No.2
                  Row(
                    spacing: 15,
                    children: [
                      //Movie year
                      MoviePropertyContainer(
                        child: Text("${movie.year}", style: movieRatestyle),
                      ),
                      //Movie genre
                      MoviePropertyContainer(
                        child: Text(movie.genre, style: moviepageRateStyle),
                      ),
                    ],
                  ),
                  /*
                  //Buttons
                  */
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 15),
                    child: Row(
                      spacing: 7,
                      children: [
                        //play button
                        Expanded(
                          child: GestureDetector(
                            onTap: () {},
                            child: Container(
                              height: 55,
                              decoration: BoxDecoration(
                                color: yellowcolor,
                                borderRadius: BorderRadius.circular(15),
                              ),
                              child: Padding(
                                padding: const EdgeInsets.only(right: 15),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(
                                      EvaIcons.arrowRight,
                                      color: blackColor,
                                      size: 40,
                                    ),
                                    Text("Watch", style: moviepageButtonText),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                        //download buton
                        GestureDetector(
                          onTap: () {},
                          child: Container(
                            height: 55,
                            width: 55,
                            decoration: BoxDecoration(
                              color: blackColor,
                              border: Border.all(
                                color: Colors.white60,
                                width: 2,
                              ),
                              borderRadius: BorderRadius.circular(15),
                            ),
                            child: Icon(
                              EvaIcons.download,
                              color: Colors.white,
                              size: 25,
                            ),
                          ),
                        ),
                        //like button
                        LikeButton(movie: movie),
                      ],
                    ),
                  ),
                  // Movie description
                  Text(
                    "The film follows the life of J. Robert Oppenheimer, the brilliant physicist who led the Manhattan Project and created the first atomic bomb.It explores the clash between scientific genius and the profound moral consequences of unleashing such destructive power.With a tense pace and multilayered storytelling, it portrays the downfall and inner torment of a man who changed the world forever.",
                    maxLines: 4,
                    overflow: TextOverflow.ellipsis,
                    style: normalTextStyle,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
