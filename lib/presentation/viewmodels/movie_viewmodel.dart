// Movie list
import 'package:flutter/material.dart';
import 'package:movio/data/movie_model.dart';

class MovieList extends ChangeNotifier {
  final List<Movie> _movies = [
    
    Movie(
      name: 'Oppenheimer',
      genre: 'Biography',
      year: 2023,
      director: 'Christopher Nolan',
      rate: 9,
      posterUrl: 'images/oppenheimer.jpg',
    ),
    Movie(
      name: 'The Dark Knight',
      genre: 'Action',
      year: 2008,
      director: 'Christopher Nolan',
      rate: 9,
      posterUrl: 'images/the_dark_knight.jpg',
    ),
    Movie(
      name: 'Interstellar',
      genre: 'Sci-Fi',
      year: 2014,
      director: 'Christopher Nolan',
      rate: 8,
      posterUrl: 'images/interstellar.jpg',
    ),
    Movie(
      name: 'Parasite',
      genre: 'Thriller',
      year: 2019,
      director: 'Bong Joon-ho',
      rate: 9,
      posterUrl: 'images/parasite.jpg',
    ),
    Movie(
      name: 'The Godfather',
      genre: 'Crime',
      year: 1972,
      director: 'Francis Ford Coppola',
      rate: 9,
      posterUrl: 'images/the_godfather.jpg',
    ),
    Movie(
      name: 'Mad Max: Fury Road',
      genre: 'Action',
      year: 2015,
      director: 'George Miller',
      rate: 8,
      posterUrl: 'images/mad_max.jpg',
    ),
  ];

  final List<Movie> _updatedseries = [
    //breaking bad
    Movie(
      name: 'Breaking Bad',
      genre: 'Crime',
      year: 2008,
      director: 'Vince Gilligan',
      rate: 9,
      posterUrl: 'images/breaking_bad.jpg',
    ),
    //game of thrones
    Movie(
      name: 'Game of Thrones',
      genre: 'Fantasy',
      year: 2011,
      director: 'David Benioff & D.B. Weiss',
      rate: 8,
      posterUrl: 'images/gameofthrons.jpg',
    ),
    //daredevil
    Movie(
      name: 'Daredevil',
      genre: 'Action',
      year: 2015,
      director: 'Drew Goddard',
      rate: 8,
      posterUrl: 'images/daredevil.jpg',
    ),
    //sopranos
    Movie(
      name: 'The Sopranos',
      genre: 'Crime',
      year: 1999,
      director: 'David Chase',
      rate: 9,
      posterUrl: 'images/sopranos.jpg',
    ),
    //walking dead
    Movie(
      name: 'The Walking Dead',
      genre: 'Horror',
      year: 2010,
      director: 'Frank Darabont',
      rate: 8,
      posterUrl: 'images/walking_dead.jpg',
    ),
    //teen wolf
    Movie(
      name: 'Teen Wolf',
      genre: 'Fantasy',
      year: 2011,
      director: 'Jeff Davis',
      rate: 7,
      posterUrl: 'images/teenwolf.jpg',
    ),
    //lucifer
    Movie(
      name: 'Lucifer',
      genre: 'Fantasy',
      year: 2016,
      director: 'Tom Kapinos',
      rate: 8,
      posterUrl: 'images/lucifer.jpg',
    ),
    //the boys
    Movie(
      name: 'The Boys',
      genre: 'Action',
      year: 2019,
      director: 'Eric Kripke',
      rate: 8,
      posterUrl: 'images/the_boys.jpg',
    ),
  ];

  final List<Movie> _series = [
    //lucifer
    Movie(
      name: 'Lucifer',
      genre: 'Fantasy',
      year: 2016,
      director: 'Tom Kapinos',
      rate: 8,
      posterUrl: 'images/lucifer2.jpg',
    ),
    //vikings
    Movie(
      name: 'Vikings',
      genre: 'Historical',
      year: 2013,
      director: 'Michael Hirst',
      rate: 8,
      posterUrl: 'images/vikings.jpg',
    ),
    //prisonbreak
    Movie(
      name: 'Prison Break',
      genre: 'Action',
      year: 2005,
      director: 'Paul Scheuring',
      rate: 8,
      posterUrl: 'images/prison_break.jpg',
    ),
    //mr robot
    Movie(
      name: 'Mr. Robot',
      genre: 'Thriller',
      year: 2015,
      director: 'Sam Esmail',
      rate: 8,
      posterUrl: 'images/mr.robot.jpg',
    ),
    //sherlock
    Movie(
      name: 'Sherlock',
      genre: 'Crime',
      year: 2010,
      director: 'Steven Moffat & Mark Gatiss',
      rate: 9,
      posterUrl: 'images/sherlock.jpg',
    ),

  ];


  static List<Movie> favorites = [];

  List<Movie> get movies => _movies;
  List<Movie> get updatedseries => _updatedseries;
  List<Movie> get series => _series;
}

// - Inception
// - The Dark Knight
// - Interstellar
// - Parasite
// - The Godfather
// - Top Gun: Maverick
// - Mad Max: Fury Road
// - John Wick
// - The Matrix
// - Oppenheimer
