import 'package:cinevia/theme/app_color.dart';
import 'package:cinevia/theme/app_text_style.dart';
import 'package:cinevia/widgets/dropdown_widget.dart';
import 'package:cinevia/widgets/schedule_movie_card_widget.dart';
import 'package:material_ui/material_ui.dart';

class SchedulePage extends StatefulWidget {
  const SchedulePage({super.key});

  @override
  State<SchedulePage> createState() => _SchedulePageState();
}

class _SchedulePageState extends State<SchedulePage> {
  String selectedDate = '07';
  String selectedCinema = 'Civil Mall';
  String selectedLanguage = 'All';
  String selectedTime = 'Any Time';

  String? selectedShowtime;

  final List<Map<String, String>> dates = [
    {'day': 'Sat', 'date': '07'},
    {'day': 'Sun', 'date': '08'},
    {'day': 'Mon', 'date': '09'},
    {'day': 'Tue', 'date': '10'},
    {'day': 'Wed', 'date': '11'},
  ];

  // Each movie contains multiple showtimes.
  final List<Map<String, dynamic>> schedules = [
    {
      'title': 'Moana',
      'image':
          'https://image.tmdb.org/t/p/w500/4JeejGugONWpJkbnvL12hVoYEDa.jpg',
      'language': 'English',
      'genre': 'Adventure',
      'cinema': 'Civil Mall',
      'rating': 'PG',
      'showtimes': [
        {'time': '11:00 AM', 'format': '2D', 'period': 'Morning'},
        {'time': '2:30 PM', 'format': '2D', 'period': 'Afternoon'},
        {'time': '6:00 PM', 'format': '3D', 'period': 'Evening'},
      ],
    },
    {
      'title': 'Gatto',
      'image': 'https://thumb.wikimedia.org/wikipedia/en/thumb/5/5e/GattoPoster.jpeg/250px-GattoPoster.jpeg',
      'language': 'English',
      'genre': 'Animation',
      'cinema': 'Civil Mall',
      'rating': 'NR',
      'showtimes': [
        {'time': '12:00 PM', 'format': '2D', 'period': 'Afternoon'},
        {'time': '4:30 PM', 'format': '2D', 'period': 'Evening'},
      ],
    },
    {
      'title': 'Ramayana',
      'image': 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQaaUVokXZHLeLP0dqqZlIvHelWPCunaVNerXKvOb_RrQ&s',
      'language': 'Hindi',
      'genre': 'Action',
      'cinema': 'Labim Mall',
      'rating': 'PG-13',
      'showtimes': [
        {'time': '1:00 PM', 'format': '2D', 'period': 'Afternoon'},
        {'time': '7:00 PM', 'format': '3D', 'period': 'Evening'},
      ],
    },
  ];

  final List<String> cinemas = [
    'All Cinemas',
    'Civil Mall',
    'Labim Mall',
  ];

  // Filter movies and their showtimes.
  List<Map<String, dynamic>> get filteredSchedules {
    return schedules
        .where((movie) {
          final matchesCinema = movie['cinema'] == selectedCinema;

          final matchesLanguage =
              selectedLanguage == 'All' ||
              movie['language'] == selectedLanguage;

          return matchesCinema && matchesLanguage;
        })
        .map((movie) {
          final filteredShowtimes =
              (movie['showtimes'] as List<Map<String, String>>).where((show) {
                return selectedTime == 'Any Time' ||
                    show['period'] == selectedTime;
              }).toList();

          return {
            ...movie,
            'showtimes': filteredShowtimes,
          };
        })
        .where((movie) {
          return (movie['showtimes'] as List).isNotEmpty;
        })
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    final movies = filteredSchedules;

    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Month heading
          const Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'NOVEMBER 2026',
                style: AppTextStyle.bodyLarge,
              ),
              Text(
                'Select a date',
                style: AppTextStyle.label,
              ),
            ],
          ),

          const SizedBox(height: 16),

          // Date selection
          SizedBox(
            height: 65,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: dates.length,
              separatorBuilder: (context, index) => const SizedBox(width: 10),
              itemBuilder: (context, index) {
                final date = dates[index];
                final isSelected = selectedDate == date['date'];

                return GestureDetector(
                  onTap: () {
                    setState(() {
                      selectedDate = date['date']!;
                      selectedShowtime = null;
                    });
                  },
                  child: Container(
                    width: 55,
                    decoration: BoxDecoration(
                      color: isSelected
                          ? AppColor.selectedSurface
                          : AppColor.surface,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(
                        color: isSelected ? AppColor.primary : AppColor.divider,
                      ),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          date['day']!,
                          style: AppTextStyle.bodySmall,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          date['date']!,
                          style: TextStyle(
                            color: isSelected
                                ? AppColor.primary
                                : AppColor.textPrimary,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),

          const SizedBox(height: 20),

          // Filter dropdowns
          Row(
            children: [
              Expanded(
                flex: 5,
                child: DropdownWidget(
                  icon: Icons.location_on_outlined,
                  value: selectedCinema,
                  options: cinemas,
                  onChanged: (value) {
                    setState(() {
                      selectedCinema = value!;
                      selectedShowtime = null;
                    });
                  },
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                flex: 3,
                child: DropdownWidget(
                  icon: Icons.language,
                  value: selectedLanguage,
                  options: const ['All', 'English', 'Hindi'],
                  onChanged: (value) {
                    setState(() {
                      selectedLanguage = value!;
                      selectedShowtime = null;
                    });
                  },
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                flex: 3,
                child: DropdownWidget(
                  icon: Icons.access_time,
                  value: selectedTime,
                  options: const [
                    'Any Time',
                    'Morning',
                    'Afternoon',
                    'Evening',
                  ],
                  onChanged: (value) {
                    setState(() {
                      selectedTime = value!;
                      selectedShowtime = null;
                    });
                  },
                ),
              ),
            ],
          ),

          const SizedBox(height: 20),

          // Movie list
          Expanded(
            child: movies.isEmpty
                ? const Center(
                    child: Text(
                      'No schedules available.',
                      style: AppTextStyle.bodyMedium,
                    ),
                  )
                : ListView.separated(
                    itemCount: movies.length,
                    separatorBuilder: (context, index) =>
                        const SizedBox(height: 14),
                    itemBuilder: (context, index) {
                      return ScheduleMovieCardWidget(
                        movie: movies[index],
                        selectedShowtime: selectedShowtime,
                        onShowtimeSelected: (showtimeId) {
                          setState(() {
                            selectedShowtime = showtimeId;
                          });
                        },
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
