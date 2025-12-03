import 'package:eva_icons_flutter/eva_icons_flutter.dart';
import 'package:flutter/material.dart';
import 'package:movio/core/constants/colors.dart';
import 'package:movio/data/movie_model.dart';
import 'package:movio/presentation/viewmodels/movie_viewmodel.dart';

class LikeButton extends StatefulWidget {
  final Movie movie;
  const LikeButton({super.key, required this.movie});

  @override
  State<LikeButton> createState() => _LikeButtonState();
}

class _LikeButtonState extends State<LikeButton> {
  bool isLiked = false;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        setState(() {
          if (isLiked == false) {
            isLiked = true;
          } else {
            isLiked = false;
          }
          MovieList.favorites.add(widget.movie);
        });
        print(isLiked);
      },
      child: Container(
        height: 55,
        width: 55,
        decoration: BoxDecoration(
          color: blackColor,
          border: Border.all(color: Colors.white60, width: 2),
          borderRadius: BorderRadius.circular(15),
        ),
        child: Icon(
          isLiked ? EvaIcons.heart : EvaIcons.heartOutline,
          color: isLiked ? Colors.red : Colors.white,
        ),
      ),
    );
  }
}