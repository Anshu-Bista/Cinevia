import 'package:cinevia/theme/app_color.dart';
import 'package:cinevia/theme/app_text_style.dart';
import 'package:material_ui/material_ui.dart';

class ScheduleMovieCardWidget extends StatelessWidget {
  const new({
    super.key,
    required this.movie,
    required this.selectedShowtime,
    required this.onShowtimeSelected,
  });

  final Map<String, dynamic> movie;
  final String? selectedShowtime;
  final ValueChanged<String> onShowtimeSelected;

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> showtimes = (movie['showtimes'] as List)
        .cast<Map<String, String>>();

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColor.surface,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Movie poster
          // Movie poster
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Image.network(
              movie['image'],
              width: 90,
              height: 135,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  width: 90,
                  height: 135,
                  color: AppColor.card,
                  child: const Icon(
                    Icons.movie,
                    color: AppColor.textMuted,
                    size: 35,
                  ),
                );
              },
            ),
          ),
          const SizedBox(width: 12),

          // Movie information and showtimes
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Title and rating
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        movie['title'],
                        style: AppTextStyle.headingSmall,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 7,
                        vertical: 3,
                      ),
                      decoration: BoxDecoration(
                        color: AppColor.primary,
                        borderRadius: BorderRadius.circular(5),
                      ),
                      child: Text(
                        movie['rating'],
                        style: AppTextStyle.bodySmall.copyWith(
                          color: AppColor.textPrimary,
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 5),

                // Language and genre
                Text(
                  '${movie['language']} • ${movie['genre']}',
                  style: AppTextStyle.bodySmall,
                ),

                const SizedBox(height: 6),

                // Cinema
                Row(
                  children: [
                    const Icon(
                      Icons.location_on_outlined,
                      size: 14,
                      color: AppColor.textMuted,
                    ),
                    const SizedBox(width: 3),
                    Expanded(
                      child: Text(
                        movie['cinema'],
                        style: AppTextStyle.bodySmall,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 12),

                // Showtimes
                Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: showtimes.map((show) {
                    final time = show['time']!;
                    final format = show['format']!;
                    final showtimeId = '${movie['title']}-$time-$format';

                    final isSelected = selectedShowtime == showtimeId;

                    return InkWell(
                      borderRadius: BorderRadius.circular(7),
                      onTap: () {
                        onShowtimeSelected(showtimeId);
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: isSelected
                              ? AppColor.selectedSurface
                              : AppColor.card,
                          borderRadius: BorderRadius.circular(7),
                          border: Border.all(
                            color: isSelected
                                ? AppColor.primary
                                : AppColor.divider,
                          ),
                        ),
                        child: Column(
                          children: [
                            Text(
                              time,
                              style: TextStyle(
                                color: isSelected
                                    ? AppColor.primary
                                    : AppColor.textPrimary,
                                fontWeight: FontWeight.w600,
                                fontSize: 11,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              format,
                              style: AppTextStyle.bodySmall,
                            ),
                          ],
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
