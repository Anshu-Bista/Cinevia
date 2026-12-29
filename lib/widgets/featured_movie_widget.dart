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

  final String imageUrl;
  final String title;
  final String description;
  final String subtitle;
  final String date;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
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

        Container(
          width: double.infinity,
          height: 300,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Colors.transparent,
                AppColor.background.withValues(alpha: 0.95),
              ],
            ),
          ),
        ),

        Positioned(
          left: 20,
          right: 20,
          bottom: 20,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'NOW SHOWING',
                style: AppTextStyle.label.copyWith(
                  color: AppColor.success,
                  letterSpacing: 2,
                ),
              ),
              const SizedBox(height: 8),

              Text(
                title,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: AppTextStyle.headingLarge,
              ),
              const SizedBox(height: 6),

              Text(
                description,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: AppTextStyle.bodyMedium,
              ),
              const SizedBox(height: 4),

              Text(
                subtitle,
                style: AppTextStyle.bodySmall,
              ),
              const SizedBox(height: 6),

              Text(
                date,
                style: AppTextStyle.label,
              ),
              const SizedBox(height: 12),

              MyButtonWidget(
                text: 'Book Now',
                onPressed: onPressed,
                width: 150,
                height: 45,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
