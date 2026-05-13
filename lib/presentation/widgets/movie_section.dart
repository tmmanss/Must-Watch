import 'package:flutter/cupertino.dart';
import 'package:what_to_watch/presentation/widgets/poster_card.dart';
import '../../data/models/movie_model/movie_model.dart';

class MovieSection extends StatelessWidget {
  final String title;
  final List<MovieModel> movies;

  const MovieSection({
    super.key,
    required this.title,
    required this.movies,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title,
            style: const TextStyle(
                fontSize: 20, fontWeight: FontWeight.bold)),
        const SizedBox(height: 10),
        SizedBox(
          height: 180,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: movies.length,
            itemBuilder: (context, index) {
              return PosterCard(
                id: movies[index].id,
                posterPath: movies[index].posterPath,
                title: movies[index].title,
                mediaType: 'movie',
                year: movies[index].releaseDate?.split('-').first,
              );
            },
          ),
        ),
        const SizedBox(height: 20),
      ],
    );
  }
}