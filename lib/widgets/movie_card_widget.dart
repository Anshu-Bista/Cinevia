import 'package:material_ui/material_ui.dart';

class MovieCardWidget extends StatelessWidget {
  const MovieCardWidget({
    super.key,
    required this.imageUrl,
    required this.title,
    required this.genre,
    required this.rating,
    required this.language,
  });

  final String imageUrl;
  final String title;
  final String genre;
  final String rating;
  final String language;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Stack(
          children: [
            AspectRatio(
              aspectRatio: 2 / 3, //movie posters general aspect ratio
              child: Image.network(
                imageUrl,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
            Positioned(
              top: 1,
              right: 1,
              child: Container(
                padding: const .all(8),
                decoration: BoxDecoration(
                  color: const Color.fromARGB(255, 192, 145, 5),
                  borderRadius: BorderRadius.circular(5),
                ),
                child: Text(
                  rating,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: .bold,
                  ),
                ),
              ),
            ),
          ],
        ),
        Text(
          title,
          textAlign: TextAlign.center,
          style: const TextStyle(fontWeight: .bold, fontSize: 16),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        Text(
          '$language · $genre',
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 13),
          maxLines: 2,
        ),
      ],
    );
  }
}
