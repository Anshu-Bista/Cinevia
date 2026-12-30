import 'package:cinevia/theme/app_text_style.dart';
import 'package:cinevia/widgets/movie_card_widget.dart';
import 'package:cinevia/widgets/movie_carousel_widget.dart';
import 'package:material_ui/material_ui.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> movies = [
      {
        'imageUrl':
            'https://image.tmdb.org/t/p/w500/4JeejGugONWpJkbnvL12hVoYEDa.jpg',
        'title': 'Moana',
        'genre': 'Animation, Adventure, Comedy',
        'rating': 'PG',
        'language': 'English',
      },
      {
        'imageUrl': 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQaaUVokXZHLeLP0dqqZlIvHelWPCunaVNerXKvOb_RrQ&s',
        'title': 'Ramayana',
        'genre': 'Epic, Action, Adventure',
        'rating': 'PG-13',
        'language': 'Hindi',
      },
      {
        'imageUrl': 'https://thumb.wikimedia.org/wikipedia/en/thumb/5/5e/GattoPoster.jpeg/250px-GattoPoster.jpeg',
        'title': 'Gatto',
        'genre': 'Animation, Comedy, Fantasy',
        'rating': 'NR',
        'language': 'Italian',
      },
    ];

    return SingleChildScrollView(
      child: Column(
        children: [

          const MovieCarouselWidget(),

          const SizedBox(height: 30),

          const Text(
            'Now Showing',
            style: AppTextStyle.headingSmall,
          ),

          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: movies.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 0.54,
            ),

            itemBuilder: (context, index) {
              final movie = movies[index];
              return MovieCardWidget(
                imageUrl: movie['imageUrl']!,
                title: movie['title']!,
                genre: movie['genre']!,
                rating: movie['rating']!,
                language: movie['language']!,
              );
            },
          ),
        ],
      ),
    );
  }
}
