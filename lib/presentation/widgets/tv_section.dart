import 'package:flutter/cupertino.dart';
import 'package:what_to_watch/presentation/widgets/poster_card.dart';
import '../../data/models/tv_model/tv_model.dart';

class TvSection extends StatelessWidget {
  final String title;
  final List<TvModel> tvList;

  const TvSection({
    super.key,
    required this.title,
    required this.tvList,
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
            itemCount: tvList.length,
            itemBuilder: (context, index) {
              return PosterCard(
                id: tvList[index].id,
                posterPath: tvList[index].posterPath,
                title: tvList[index].name,
                mediaType: 'tv',
                year: tvList[index].firstAirDate?.split('-').first,
              );
            },
          ),
        ),
        const SizedBox(height: 20),
      ],
    );
  }
}