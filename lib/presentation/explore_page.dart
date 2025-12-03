import 'dart:ui';

import 'package:card_swiper/card_swiper.dart';
import 'package:eva_icons_flutter/eva_icons_flutter.dart';
import 'package:flutter/material.dart';
import 'package:movio/core/constants/colors.dart';
import 'package:movio/core/constants/textstyles.dart';
import 'package:movio/core/widgets/large_movie_card.dart';
import 'package:movio/core/widgets/series_card.dart';
import 'package:movio/core/widgets/update_series_card.dart';
import 'package:movio/data/movie_model.dart';
import 'package:movio/presentation/viewmodels/movie_viewmodel.dart';

class ExplorePage extends StatefulWidget {
  const ExplorePage({super.key});

  @override
  State<ExplorePage> createState() => _ExplorePageState();
}

class _ExplorePageState extends State<ExplorePage> {
  //movie list
  final List<Movie> movies = MovieList().movies;
  final List<Movie> updatedseries = MovieList().updatedseries;
  final List<Movie> series = MovieList().series;

  String bgimage = MovieList().movies[0].posterUrl;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      body: AnimatedContainer(
        duration: Duration(milliseconds: 500),
        decoration: BoxDecoration(
          color: blackColor,
          image: DecorationImage(
            image: AssetImage(bgimage),
            alignment: AlignmentGeometry.topCenter,
          ),
        ),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 90, sigmaY: 90),
          child: SafeArea(
            child: SingleChildScrollView(
              physics: BouncingScrollPhysics(),
              clipBehavior: Clip.none,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(20, 10, 20, 30),
                    child: Row(
                      children: [
                        Icon(EvaIcons.tv, color: yellowcolor, size: 35),
                        Padding(
                          padding: const EdgeInsets.only(top: 5),
                          child: Text('Movio', style: movioTitleStyle),
                        ),
                        Spacer(),
                        Icon(EvaIcons.search, color: yellowcolor, size: 35),
                      ],
                    ),
                  ),
                  /*
                  //
                  // Todays section swiper
                  //
                  */
                  Padding(
                    padding: const EdgeInsets.only(left: 20, bottom: 10),
                    child: Text('Today\'s Picks', style: swiperTitleStyle),
                  ),
                  SizedBox(
                    height: 500,
                    child: Swiper(
                      loop: false,
                      onIndexChanged: (index) {
                        setState(() {
                          bgimage = movies[index].posterUrl;
                        });
                      },
                      itemCount: movies.length,
                      viewportFraction: 0.75,
                      scale: 0.75,
                      itemBuilder: (BuildContext context, int index) {
                        return LargeMovieCard(movie: movies[index]);
                      },
                    ),
                  ),
                  /*
                  //
                  // Updated Series Section
                  //
                  */
                  Padding(
                    padding: const EdgeInsets.only(
                      left: 20,
                      bottom: 4,
                      top: 30,
                    ),
                    child: Text('Updated Series', style: swiperTitleStyle),
                  ),
                  SizedBox(
                    height: 180,
                    child: ListView.builder(
                      cacheExtent: 500000,
                      physics:BouncingScrollPhysics(decelerationRate: ScrollDecelerationRate.normal),
                      scrollDirection: Axis.horizontal,
                      itemCount: updatedseries.length,
                      itemBuilder: (context, index) {
                        return UpdateSeriesCard(series: updatedseries[index]);
                      },
                    ),
                  ),
                  /*
                  //
                  // All Series section
                  //
                  */
                  Padding(
                    padding: const EdgeInsets.only(left: 20, bottom: 4, top: 8),
                    child: Text('Series', style: swiperTitleStyle),
                  ),
                  SizedBox(
                    height: 380,
                    child: ListView.builder(
                      addAutomaticKeepAlives: true,
                      cacheExtent: 500000,
                      restorationId: 'seriesListView',
                      physics: BouncingScrollPhysics(),
                      scrollDirection: Axis.horizontal,
                      itemCount: series.length,
                      itemBuilder: (context, index) {
                        return SeriesCard(series: series[index]);
                      },
                    ),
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
