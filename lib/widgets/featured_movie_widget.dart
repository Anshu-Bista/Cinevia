import 'package:cinevia/widgets/button_widget.dart';
import 'package:material_ui/material_ui.dart';

class FeaturedMovieWidget extends StatelessWidget {
  const FeaturedMovieWidget({
    super.key,
    required this.imageUrl,
    required this.title,
    required this.description,
    required this.subtitle,
    required this.date,
    required this.onPressed,
  });

  // Movie information
  final String imageUrl;
  final String title;
  final String description;
  final String subtitle;
  final String date;

  // Button action
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // Background image
        Image.network(
          imageUrl,
          width: double.infinity,
          height: 300,
          fit: BoxFit.cover,
        ),

        // Black overlay
        Positioned.fill(
          child: Container(
            color: Colors.black.withValues(alpha: 0.6),
          ),
        ),

        // Movie information
        Positioned(
          top: 20,
          left: 16,
          right: 16,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "NOW SHOWING",
                style: TextStyle(
                  color: Color.fromARGB(255, 108, 236, 112),
                  fontSize: 13,
                  fontWeight: .bold,
                  letterSpacing: 2,
                ),
              ),

              SizedBox(height: 8),

              Text(
                title,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 32,
                  fontWeight: .bold,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),

              SizedBox(height: 40),

              Text(
                description,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 15,
                  fontWeight: .w600,
                ),
              ),

              SizedBox(height: 4),

              Text(
                subtitle,
                style: TextStyle(
                  color: Colors.white70,
                  fontSize: 13,
                ),
              ),

              SizedBox(height: 80),

              Text(
                date,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 12,
                  fontWeight: .bold,
                ),
              ),
            ],
          ),
        ),

        // Book Now button
        Positioned(
          bottom: 16,
          right: 16,
          child: MyButtonWidget(
            text: "Book Now",
            onPressed: onPressed,
            width: 150,
            height: 45,
          ),
        ),
      ],
    );
  }
}