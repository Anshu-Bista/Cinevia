
import 'package:cinevia/widgets/featured_movie_widget.dart';
import 'package:cinevia/widgets/page_indicator_widget.dart';
import 'package:material_ui/material_ui.dart';

class MovieCarouselWidget extends StatefulWidget {
  const MovieCarouselWidget({super.key});

  @override
  State<MovieCarouselWidget> createState() => _MovieCarouselWidgetState();
}

class _MovieCarouselWidgetState extends State<MovieCarouselWidget> {
  int currentIndex = 0;

  final PageController _pageController = PageController();

  final List<Map<String, String>> movies = [
    {
      'imageUrl':
          'https://image.tmdb.org/t/p/w500/4JeejGugONWpJkbnvL12hVoYEDa.jpg',
      'title': 'Moana',
      'description': 'Adventure awaits on the big screen',
      'subtitle': 'A journey beyond the horizon',
      'date': '01/04',
    },
    {
      'imageUrl':
          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQaaUVokXZHLeLP0dqqZlIvHelWPCunaVNerXKvOb_RrQ&s',
      'title': 'Ramayana',
      'description': 'An epic journey begins',
      'subtitle': 'Experience the legendary tale',
      'date': '02/04',
    },
    {
      'imageUrl':
          'https://thumb.wikimedia.org/wikipedia/en/thumb/5/5e/GattoPoster.jpeg/250px-GattoPoster.jpeg',
      'title': 'Gatto',
      'description': 'A magical adventure awaits',
      'subtitle': 'Discover a world of imagination',
      'date': '03/04',
    },
  ];

  void changeMovie(int index) {
    if (index < 0 || index >= movies.length) return;

    _pageController.animateToPage(
      index,
      duration: const Duration(milliseconds: 350),
      curve: Curves.easeInOut,
    );
  }

  void handleTap(TapUpDetails details, BoxConstraints constraints) {
    final tapPosition = details.localPosition.dx;
    final screenWidth = constraints.maxWidth;

    if (tapPosition < screenWidth / 2) {
      changeMovie(currentIndex - 1);
    } else {
      changeMovie(currentIndex + 1);
    }
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          height: 300,
          child: LayoutBuilder(
            builder: (context, constraints) {
              return GestureDetector(
                behavior: HitTestBehavior.translucent,
                onTapUp: (details) =>
                    handleTap(details, constraints),
                child: PageView.builder(
                  controller: _pageController,
                  itemCount: movies.length,
                  onPageChanged: (index) {
                    setState(() {
                      currentIndex = index;
                    });
                  },
                  itemBuilder: (context, index) {
                    final movie = movies[index];

                    return FeaturedMovieWidget(
                      imageUrl: movie['imageUrl']!,
                      title: movie['title']!,
                      description: movie['description']!,
                      subtitle: movie['subtitle']!,
                      date: movie['date']!,
                      onPressed: () {},
                    );
                  },
                ),
              );
            },
          ),
        ),

        const SizedBox(height: 12),

        PageIndicatorWidget(
          itemCount: movies.length,
          currentIndex: currentIndex,
          activeColor: const Color.fromARGB(255, 192, 145, 5),
          inactiveColor: Colors.transparent,
          inactiveBorderColor: const Color.fromARGB(255, 192, 145, 5),
          dotSize: 8,
          spacing: 8,
        ),
      ],
    );
  }
}
