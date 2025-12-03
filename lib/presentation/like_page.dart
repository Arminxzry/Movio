import 'dart:ui';
import 'package:card_swiper/card_swiper.dart';
import 'package:eva_icons_flutter/eva_icons_flutter.dart';
import 'package:flutter/material.dart';
import 'package:movio/core/constants/colors.dart';
import 'package:movio/core/constants/textstyles.dart';
import 'package:movio/core/widgets/large_movie_card.dart';
import 'package:movio/data/movie_model.dart';
import 'package:movio/presentation/viewmodels/movie_viewmodel.dart';

class LikePage extends StatelessWidget {
  const LikePage({super.key});


  Widget _likePageViewHandler(List<Movie> movies, String bgimage) {
    if (MovieList.favorites.isEmpty == false) {
      return LikePageView(movies: movies, bgimage: bgimage);
    } else {
      return EmptyLikePage();
    }
  }

  Widget build(BuildContext context) {
    final List<Movie> movies = MovieList.favorites;
    String bgimage = MovieList().movies[0].posterUrl;

    return Scaffold(
      backgroundColor: blackColor,
      body: _likePageViewHandler(movies, bgimage),
    );
  }
}

// ignore: must_be_immutable
class LikePageView extends StatefulWidget {
  String bgimage;
  final List<Movie> movies;

  LikePageView({super.key, required this.bgimage, required this.movies});

  @override
  State<LikePageView> createState() => _LikePageViewState();
}

class _LikePageViewState extends State<LikePageView> {
  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: Duration(milliseconds: 500),
      decoration: BoxDecoration(
        color: blackColor,
        image: DecorationImage(image: AssetImage(widget.bgimage)),
      ),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 90, sigmaY: 90),
        child: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /*
                //User Greeting section
                */
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    RichText(
                      text: TextSpan(
                        children: [
                          TextSpan(
                            text: 'Save your ',
                            style: likePageTitleStyle,
                          ),
                          TextSpan(
                            text: 'Favorite',
                            style: likePageTitleStyle.copyWith(
                              color: yellowcolor,
                            ),
                          ),
                        ],
                      ),
                    ),
                    RichText(
                      text: TextSpan(
                        children: [
                          TextSpan(
                            text: 'Movies ',
                            style: likePageTitleStyle.copyWith(
                              color: yellowcolor,
                            ),
                          ),
                          TextSpan(
                            text: 'to watch later.',
                            style: likePageTitleStyle,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              /*
                //Liked Movies list   ELSE -->   Empty list vector
                */
              SizedBox(height: 50),
              SizedBox(
                height: 630,
                child: Swiper(
                  loop: false,
                  onIndexChanged: (index) {
                    setState(() {
                      widget.bgimage = widget.movies[index].posterUrl;
                    });
                  },
                  itemCount: widget.movies.length,
                  viewportFraction: 0.85,
                  scale: 0.75,
                  itemBuilder: (BuildContext context, int index) {
                    return LargeMovieCard(movie: widget.movies[index]);
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class EmptyLikePage extends StatelessWidget {
  const EmptyLikePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(EvaIcons.tv, color: yellowcolor, size: 100),
          /*
          //User Greeting section
          */
          Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              RichText(
                text: TextSpan(
                  children: [
                    TextSpan(text: 'Save your ', style: likePageTitleStyle),
                    TextSpan(
                      text: 'Favorite',
                      style: likePageTitleStyle.copyWith(color: yellowcolor),
                    ),
                  ],
                ),
              ),
              RichText(
                text: TextSpan(
                  children: [
                    TextSpan(
                      text: 'Movies ',
                      style: likePageTitleStyle.copyWith(color: yellowcolor),
                    ),
                    TextSpan(
                      text: 'to watch later.',
                      style: likePageTitleStyle,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
