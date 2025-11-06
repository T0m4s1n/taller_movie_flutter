import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../models/movie.dart';
import '../services/movie_service.dart';
import 'movie_detail_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Movie> _movies = [];
  bool _isLoading = true;
  DateTime _selectedDate = DateTime.now();

  @override
  void initState() {
    super.initState();
    _loadMovies();
  }

  Future<void> _loadMovies() async {
    setState(() {
      _isLoading = true;
    });
    final movies = await MovieService.getPopularMovies();
    setState(() {
      _movies = movies;
      _isLoading = false;
    });
  }

  List<DateTime> _getDateRange() {
    final List<DateTime> dates = [];
    final startDate = DateTime.now().subtract(const Duration(days: 2));
    for (int i = 0; i < 14; i++) {
      dates.add(startDate.add(Duration(days: i)));
    }
    return dates;
  }

  String _getDayAbbreviation(int weekday) {
    // weekday: 1 = Monday, 2 = Tuesday, ..., 7 = Sunday
    switch (weekday) {
      case 1: // Monday
        return 'Mo';
      case 2: // Tuesday
        return 'Tu';
      case 3: // Wednesday
        return 'We';
      case 4: // Thursday
        return 'Th';
      case 5: // Friday
        return 'Fri';
      case 6: // Saturday
        return 'Sat';
      case 7: // Sunday
        return 'Sun';
      default:
        return 'Mo';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        top: false,
        bottom: false,
        child: Column(
          children: [
            // Search Bar
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 50, 20, 16),
              child: Container(
                height: 50,
                decoration: BoxDecoration(
                  color: const Color(0xFFFAFAFA),
                  borderRadius: BorderRadius.circular(25),
                ),
                child: TextField(
                  maxLines: 1,
                  decoration: InputDecoration(
                    hintText: 'Search',
                    hintStyle: const TextStyle(
                      color: Color(0xFF9E9E9E),
                      fontSize: 16,
                      fontFamily: 'Morn',
                      fontWeight: FontWeight.w300,
                    ),
                    suffixIcon: const Icon(
                      Icons.search,
                      color: Color(0xFFFF4081),
                      size: 24,
                    ),
                    border: InputBorder.none,
                    contentPadding: const EdgeInsets.symmetric(horizontal: 20),
                  ),
                ),
              ),
            ),

            // Title
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Explore',
                      style: const TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.w400,
                        color: Color(0xFF0D47A1),
                        fontFamily: 'Poppins',
                      ),
                    ),
                    Text(
                      'Top Movies',
                      style: const TextStyle(
                        fontSize: 40,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF0D47A1),
                        fontFamily: 'Poppins',
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Date Selector
            SizedBox(
              height: 110,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                itemCount: _getDateRange().length,
                itemBuilder: (context, index) {
                  final date = _getDateRange()[index];
                  final isSelected = date.day == _selectedDate.day &&
                      date.month == _selectedDate.month &&
                      date.year == _selectedDate.year;
                  final weekday = date.weekday; // 1 = Monday, 7 = Sunday
                  final dayName = _getDayAbbreviation(weekday);
                  final dayNumber = date.day.toString();

                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        _selectedDate = date;
                      });
                    },
                    child: Container(
                      width: 75,
                      height: 90,
                      margin: const EdgeInsets.only(right: 12),
                      decoration: BoxDecoration(
                        color: isSelected
                            ? const Color(0xFFFF4081)
                            : const Color(0xFFF5F5F5),
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: isSelected
                            ? [
                                BoxShadow(
                                  color: const Color(0xFFFF4081)
                                      .withValues(alpha: 0.3),
                                  blurRadius: 8,
                                  offset: const Offset(0, 4),
                                ),
                              ]
                            : null,
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            dayName,
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w400,
                              color: isSelected
                                  ? Colors.white
                                  : const Color(0xFF757575),
                              fontFamily: 'Morn',
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            dayNumber,
                            style: TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.w700,
                              color: isSelected
                                  ? Colors.white
                                  : const Color(0xFF424242),
                              fontFamily: 'Morn',
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),

            // Movie Posters
            Expanded(
              child: _isLoading
                  ? const Center(child: CircularProgressIndicator())
                  : ListView(
                      children: [
                        // Movie Posters Section
                        SizedBox(
                          height: 320,
                          child: ListView.builder(
                            scrollDirection: Axis.horizontal,
                            padding: const EdgeInsets.only(
                              left: 20,
                              right: 0,
                              top: 16,
                              bottom: 16,
                            ),
                            itemCount: _movies.length,
                            itemBuilder: (context, index) {
                              final movie = _movies[index];
                              return GestureDetector(
                                onTap: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => MovieDetailScreen(
                                        movieId: movie.id,
                                      ),
                                    ),
                                  );
                                },
                                child: Container(
                                  width: 220,
                                  height: 300,
                                  margin: const EdgeInsets.only(right: 16),
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(16),
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.black.withValues(alpha: 0.1),
                                        blurRadius: 8,
                                        offset: const Offset(0, 4),
                                      ),
                                    ],
                                  ),
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(16),
                                    child: movie.posterPath != null
                                        ? Image.network(
                                            movie.posterUrl,
                                            fit: BoxFit.cover,
                                            errorBuilder:
                                                (context, error, stackTrace) {
                                              return Container(
                                                color: const Color(0xFFE0E0E0),
                                                child: const Center(
                                                  child: Icon(
                                                    Icons.movie,
                                                    size: 50,
                                                    color: Color(0xFF9E9E9E),
                                                  ),
                                                ),
                                              );
                                            },
                                          )
                                        : Container(
                                            color: const Color(0xFFE0E0E0),
                                            child: const Center(
                                              child: Icon(
                                                Icons.movie,
                                                size: 50,
                                                color: Color(0xFF9E9E9E),
                                              ),
                                            ),
                                          ),
                                  ),
                                ),
                              );
                            },
                          ),
                        ),

                        // Trailers Section
                        Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 20,
                            vertical: 8,
                          ),
                          child: Align(
                            alignment: Alignment.centerLeft,
                            child: Text(
                              'Trailers',
                              style: const TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.w400,
                                color: Color(0xFF212121),
                                fontFamily: 'Poppins',
                              ),
                            ),
                          ),
                        ),

                        SizedBox(
                          height: 125,
                          child: ListView.builder(
                            scrollDirection: Axis.horizontal,
                            padding: const EdgeInsets.only(
                              left: 20,
                              right: 0,
                              top: 12,
                              bottom: 12,
                            ),
                            itemCount: 10,
                            itemBuilder: (context, index) {
                              // Using placeholder images with proper 16:9 landscape aspect ratio for trailers
                              final trailerImages = [
                                'https://picsum.photos/seed/movie1/180/101',
                                'https://picsum.photos/seed/movie2/180/101',
                                'https://picsum.photos/seed/movie3/180/101',
                                'https://picsum.photos/seed/movie4/180/101',
                                'https://picsum.photos/seed/movie5/180/101',
                                'https://picsum.photos/seed/movie6/180/101',
                                'https://picsum.photos/seed/movie7/180/101',
                                'https://picsum.photos/seed/movie8/180/101',
                                'https://picsum.photos/seed/movie9/180/101',
                                'https://picsum.photos/seed/movie10/180/101',
                              ];
                              
                              return Container(
                                width: 180,
                                height: 101,
                                margin: const EdgeInsets.only(right: 12),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(16),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black.withValues(alpha: 0.15),
                                      blurRadius: 8,
                                      offset: const Offset(0, 4),
                                    ),
                                  ],
                                ),
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(16),
                                  child: Stack(
                                    children: [
                                      // Trailer thumbnail image
                                      CachedNetworkImage(
                                        imageUrl: trailerImages[index % trailerImages.length],
                                        width: 180,
                                        height: 101,
                                        fit: BoxFit.cover,
                                        placeholder: (context, url) => Container(
                                          color: const Color(0xFFE0E0E0),
                                          child: const Center(
                                            child: CircularProgressIndicator(),
                                          ),
                                        ),
                                        errorWidget: (context, url, error) => Container(
                                          color: const Color(0xFFE0E0E0),
                                          child: const Center(
                                            child: Icon(
                                              Icons.movie,
                                              size: 50,
                                              color: Color(0xFF9E9E9E),
                                            ),
                                          ),
                                        ),
                                      ),
                                      // Play icon overlay - top left (small circular with dark background)
                                      Positioned(
                                        top: 8,
                                        left: 8,
                                        child: Container(
                                          width: 32,
                                          height: 32,
                                          decoration: BoxDecoration(
                                            color: Colors.black.withValues(alpha: 0.7),
                                            shape: BoxShape.circle,
                                          ),
                                          child: const Icon(
                                            Icons.play_arrow,
                                            size: 20,
                                            color: Colors.white,
                                          ),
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
                      ],
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

