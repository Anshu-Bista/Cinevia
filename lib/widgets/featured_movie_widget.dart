
import 'package:cinevia/theme/app_color.dart';
import 'package:cinevia/theme/app_text_style.dart';
import 'package:cinevia/widgets/button_widget.dart';
import 'package:material_ui/material_ui.dart';

class FeaturedMovieWidget extends StatelessWidget {
  const new({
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
        SizedBox(
          width: double.infinity,
          height: 300,
          child: Image.network(
            imageUrl,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) {
              return const ColoredBox(
                color: AppColor.card,
                child: Icon(
                  Icons.movie,
                  color: AppColor.textMuted,
                  size: 50,
                ),
              );
            },
          ),
        ),

        // Black overlay
        Positioned.fill(
          child: ColoredBox(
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
                'NOW SHOWING',
                style: AppTextStyle.label.copyWith(
                  color: AppColor.success,
                  letterSpacing: 2,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 8),

              Text(
                title,
                style: AppTextStyle.headingLarge.copyWith(
                  fontSize: 32,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),

              const SizedBox(height: 40),

              Text(
                description,
                style: AppTextStyle.bodyLarge.copyWith(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                ),
              ),

              const SizedBox(height: 4),

              Text(
                subtitle,
                style: AppTextStyle.bodySmall.copyWith(
                  color: AppColor.textPrimary.withValues(alpha: 0.9),
                  fontSize: 13,
                ),
              ),

              const SizedBox(height: 40),

              Text(
                date,
                style: AppTextStyle.label.copyWith(
                  color: AppColor.textPrimary,
                  fontWeight: FontWeight.bold,
                  fontSize: 12,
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
            text: 'Book Now',
            onPressed: onPressed,
            width: 150,
            height: 45,
          ),
        ),
      ],
    );
  }
}
