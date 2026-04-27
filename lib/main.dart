import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import 'data/api_provider.dart';
import 'model/popular_movies.dart';

void main() => runApp(MoviesApp());

class MoviesApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Movies App',
      theme: ThemeData(
        primarySwatch: Colors.indigo,
      ), // ThemeData
      home: Home(),
    ); // MaterialApp
  }
}

class Home extends StatefulWidget {
  @override
  _HomeState createState() => _HomeState();
}

class _HomeState extends State<Home> {
  ApiProvider apiProvider = ApiProvider();
  late Future<PopularMovies> popularMovies;

  String imageBaseUrl = 'https://image.tmdb.org/t/p/w500';

  @override
  void initState() {
    super.initState();
    popularMovies = apiProvider.getPopularMovies();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Movies Apps'),
      ), // AppBar
      body: FutureBuilder(
        future: popularMovies,
        builder: (BuildContext context, AsyncSnapshot snapshot) {
          if (snapshot.hasData) {
            print("Has Data: ${snapshot.hasData}");
            return ListView.builder(
              itemCount: snapshot.data.results.length,
              itemBuilder: (BuildContext context, int index) {
                return moviesItem(
                  poster:
                      '$imageBaseUrl${snapshot.data.results[index].posterPath}',
                  title: '${snapshot.data.results[index].title}',
                  date: '${snapshot.data.results[index].releaseDate}',
                  voteAverage:
                      '${snapshot.data.results[index].voteAverage}',
                  onTap: () {
                    Navigator.of(context).push(MaterialPageRoute(
                        builder: (context) => MovieDetail(
                              movie: snapshot.data.results[index],
                            ))); // MovieDetail // MaterialPageRoute
                  });
              },
            ); // ListView.builder
          } else if (snapshot.hasError) {
            print("Has Error: ${snapshot.error}");
            return Center(
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Text(
                  'Error: ${snapshot.error}',
                  style: TextStyle(color: Colors.red),
                  textAlign: TextAlign.center,
                ),
              ),
            );
          } else {
            print("Loading...");
            return Center(child: CircularProgressIndicator());
          }
        },
      ), // FutureBuilder
    ); // Scaffold
  }

  Widget moviesItem(
      {required String poster,
      required String title,
      required String date,
      required String voteAverage,
      required Function() onTap}) {
    return InkWell(
      onTap: onTap,
      child: Container(
        margin: EdgeInsets.all(10),
        child: Card(
          child: Container(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Container(
                  width: 120,
                  child: CachedNetworkImage(
                    imageUrl: poster,
                  ), // CachedNetworkImage
                ), // Container
                SizedBox(
                  width: 20,
                ), // SizedBox
                Expanded(
                  child: Container(
                    margin: EdgeInsets.only(top: 20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: <Widget>[
                        Text(
                          title,
                          style: TextStyle(
                              fontSize: 18, fontWeight: FontWeight.w600),
                        ), // Text
                        SizedBox(
                          height: 10,
                        ), // SizedBox
                        Row(
                          children: <Widget>[
                            Icon(
                              Icons.calendar_today,
                              size: 12,
                            ), // Icon
                            SizedBox(
                              width: 5,
                            ), // SizedBox
                            Text(date),
                          ],
                        ), // Row
                        SizedBox(
                          height: 10,
                        ), // SizedBox
                        Row(
                          children: <Widget>[
                            Icon(
                              Icons.star,
                              size: 12,
                            ), // Icon
                            SizedBox(
                              width: 5,
                            ), // SizedBox
                            Text(voteAverage),
                          ],
                        ), // Row
                      ],
                    ), // Column
                  ), // Container
                ), // Expanded
              ],
            ), // Row
          ), // Container
        ), // Card
      ), // Container
    ); // InkWell
  }
}

class MovieDetail extends StatelessWidget {
  final Results movie;

  const MovieDetail({Key? key, required this.movie}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(movie.title),
      ), // AppBar
      body: Container(
        child: Text(movie.overview),
      ), // Container
    ); // Scaffold
  }
}