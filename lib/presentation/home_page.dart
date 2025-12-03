import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_card_swiper/flutter_card_swiper.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:movio/core/constants/colors.dart';
import 'package:movio/core/constants/textstyles.dart';
import 'package:movio/core/widgets/movie_card.dart';
import 'package:movio/data/movie_model.dart';
import 'package:movio/presentation/viewmodels/movie_viewmodel.dart';
import 'package:movio/services/palette_extractor.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final CardSwiperController controller = CardSwiperController();
  final List<Movie> cards = MovieList().movies;
  bool isLoadingPalettes = true;
  Color bgColor = blackColor;
  Color primaryColor = greyColor900;

  @override
  void initState() {
    super.initState();
    _preloadPalettes();
  }

  Future<void> _preloadPalettes() async {
    // Cache all the palettes before building the UI
    for (var card in cards) {
      final image = AssetImage(card.posterUrl);
      await PaletteService.generateGradientFromImage(
        image,
        cacheKey: card.posterUrl,
      );
    }
    // Set initial background colors from the first card's palette
    // Set firstpalette & turn off loading
    setState(() {
      final firstPalette = PaletteService.get(cards.first.posterUrl)!;
      bgColor = firstPalette;
      isLoadingPalettes = false;
    });
  }

  Widget buildLoadingScreen() {
    if (isLoadingPalettes) {
      return Center(
        child: LoadingAnimationWidget.halfTriangleDot(
          color: primeryColor,
          size: 50,
        ),
      );
    } else {
      return CardSwiper(
        duration: Durations.medium2,
        numberOfCardsDisplayed: 3,
        backCardOffset: const Offset(0, -70),
        controller: controller,
        cardsCount: cards.length,
        allowedSwipeDirection: AllowedSwipeDirection.only(down: true),
        onSwipe: (previousIndex, currentIndex, direction) {
          // 1: Get the palette
          final cachedColor = PaletteService.get(
            cards[currentIndex!].posterUrl,
          );
          // 2: Update palette
          setState(() {
            bgColor = cachedColor!;
          });
          // 3: Swipe the card
          return true;
        },
        cardBuilder:
            (
              context,
              index,
              horizontalThresholdPercentage,
              verticalThresholdPercentage,
            ) {
              return MovieCard(movie: cards[index]);
            },
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: AnimatedContainer(
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeInOut,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [bgColor, blackColor],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            stops: [0.5, 0.8],
          ),
        ),
        child: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // User Greeting section
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    RichText(
                      text: TextSpan(
                        children: [
                          TextSpan(text: 'Hey, ', style: greetStyle),
                          TextSpan(
                            text: 'Jason!',
                            style: greetStyle.copyWith(color: yellowcolor),
                          ),
                        ],
                      ),
                    ),
                    RichText(text: TextSpan(
                      children: [
                        TextSpan(
                          text: 'Here is your ',
                          style: greetStyle,
                        ),
                        TextSpan(
                          text: 'Daily ',
                          style: greetStyle.copyWith(color: yellowcolor),
                        ),
                        TextSpan(
                          text: 'selection.',
                          style: greetStyle,
                        )

                      ]
                    ))
                  ],
                ),
              ),

              // Card Swiper list section
              SizedBox(height: 90),
              Expanded(child: buildLoadingScreen()),
            ],
          ),
        ),
      ),
    );
  }
}
