import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../models/movie.dart';
import '../services/movie_service.dart';

class MovieDetailScreen extends StatefulWidget {
  final int movieId;

  const MovieDetailScreen({super.key, required this.movieId});

  @override
  State<MovieDetailScreen> createState() => _MovieDetailScreenState();
}

class _MovieDetailScreenState extends State<MovieDetailScreen> {
  MovieDetails? _movie;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadMovieDetails();
  }

  Future<void> _loadMovieDetails() async {
    setState(() {
      _isLoading = true;
    });
    final movie = await MovieService.getMovieDetails(widget.movieId);
    setState(() {
      _movie = movie;
      _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return Scaffold(
        backgroundColor: Colors.white,
        body: const Center(child: CircularProgressIndicator()),
      );
    }

    if (_movie == null) {
      return Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: Colors.white,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back, color: Colors.black),
            onPressed: () => Navigator.pop(context),
          ),
        ),
        body: const Center(child: Text('Movie not found')),
      );
    }

    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
            // Header Image
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              height: MediaQuery.of(context).size.height * 0.5,
              child: ClipRRect(
                borderRadius: const BorderRadius.only(
                  bottomLeft: Radius.circular(40),
                  bottomRight: Radius.circular(40),
                ),
                child: _movie!.backdropPath != null
                  ? CachedNetworkImage(
                      imageUrl: _movie!.backdropUrl,
                      fit: BoxFit.cover,
                      placeholder: (context, url) => Container(
                        color: const Color(0xFFFF4081),
                        child: const Center(
                          child: CircularProgressIndicator(
                            color: Colors.white,
                          ),
                        ),
                      ),
                      errorWidget: (context, url, error) => Container(
                        color: const Color(0xFFFF4081),
                        child: const Center(
                          child: Icon(Icons.movie, color: Colors.white, size: 50),
                        ),
                      ),
                    )
                  : Container(
                      color: const Color(0xFFFF4081),
                      child: const Center(
                        child: Icon(Icons.movie, color: Colors.white, size: 50),
                      ),
                    ),
              ),
            ),

          // Back Button
          Positioned(
            top: 50,
            left: 20,
            child: GestureDetector(
              onTap: () => Navigator.pop(context),
              child: Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: Colors.grey.withValues(alpha: 0.7),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(
                  Icons.arrow_back,
                  color: Colors.white,
                  size: 24,
                ),
              ),
            ),
          ),

          // Floating Info Card
          Positioned(
            top: MediaQuery.of(context).size.height * 0.5 - 120,
            left: 20,
            right: 20,
            child: Material(
              elevation: 8,
              borderRadius: BorderRadius.circular(20),
              color: Colors.white,
              child: Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.1),
                      blurRadius: 20,
                      offset: const Offset(0, 10),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                  // Title and IMDb Row
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Text(
                          _movie!.title.toUpperCase(),
                          style: const TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.w700,
                            color: Color(0xFF212121),
                            fontFamily: 'Poppins',
                          ),
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFFF5C518),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: const Text(
                          'IMDb',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                            color: Color(0xFF000000),
                            fontFamily: 'Poppins',
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 8),

                  // Rating Stars
                  Row(
                    children: [
                      ...List.generate(4, (index) {
                        return const Icon(
                          Icons.star,
                          color: Color(0xFFFFD700),
                          size: 20,
                        );
                      }),
                      const Icon(
                        Icons.star_half,
                        color: Color(0xFFFFD700),
                        size: 20,
                      ),
                    ],
                  ),

                  const SizedBox(height: 20),

                  // Key Details Row
                  Row(
                    children: [
                      Expanded(
                        child: _buildDetailItem('Year', _movie!.releaseDate.split('-')[0]),
                      ),
                      Expanded(
                        child: _buildDetailItem(
                          'Type',
                          _movie!.genres.isNotEmpty ? _movie!.genres[0] : 'Movie',
                          isHighlighted: true,
                        ),
                      ),
                      Expanded(
                        child: _buildDetailItem('Hour', _movie!.formattedRuntime),
                      ),
                      if (_movie!.director != null)
                        Expanded(
                          child: _buildDetailItem('Director', _movie!.director!),
                        ),
                    ],
                  ),
                ],
              ),
              ),
            ),
          ),

          // Background Content (Plot Summary and Cast)
          Positioned(
            top: MediaQuery.of(context).size.height * 0.5 - 20,
            left: 0,
            right: 0,
            bottom: 0,
            child: Container(
              color: Colors.white,
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(24, 140, 24, 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Plot Summary
                  const Text(
                    'Plot Summary',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w400,
                      color: Color(0xFF212121),
                      fontFamily: 'Poppins',
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    _movie!.overview,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                      color: Color(0xFF424242),
                      fontFamily: 'Poppins',
                      height: 1.5,
                    ),
                  ),

                  const SizedBox(height: 24),

                  // Genres
                  Wrap(
                    spacing: 12,
                    runSpacing: 12,
                    children: _movie!.genres.map((genre) {
                      return Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 8,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFFF5F5F5),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          genre,
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w400,
                            color: Color(0xFF212121),
                            fontFamily: 'Poppins',
                          ),
                        ),
                      );
                    }).toList(),
                  ),

                  const SizedBox(height: 32),

                  // Cast Section
                  const Text(
                    'Cast',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w400,
                      color: Color(0xFF212121),
                      fontFamily: 'Poppins',
                    ),
                  ),
                  const SizedBox(height: 16),

                  SizedBox(
                    height: 120,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: _movie!.cast.length,
                      itemBuilder: (context, index) {
                        final castMember = _movie!.cast[index];
                        return Container(
                          width: 80,
                          margin: const EdgeInsets.only(right: 16),
                          child: Column(
                            children: [
                              Container(
                                width: 70,
                                height: 70,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    color: const Color(0xFFE0E0E0),
                                    width: 2,
                                  ),
                                ),
                                child: ClipOval(
                                  child: castMember.profilePath != null
                                      ? CachedNetworkImage(
                                          imageUrl: castMember.profileUrl,
                                          fit: BoxFit.cover,
                                          placeholder: (context, url) =>
                                              Container(
                                            color: const Color(0xFFE0E0E0),
                                            child: const Center(
                                              child:
                                                  CircularProgressIndicator(),
                                            ),
                                          ),
                                          errorWidget: (context, url, error) =>
                                              Container(
                                            color: const Color(0xFFE0E0E0),
                                            child: const Icon(
                                              Icons.person,
                                              color: Color(0xFF9E9E9E),
                                            ),
                                          ),
                                        )
                                      : Container(
                                          color: const Color(0xFFE0E0E0),
                                          child: const Icon(
                                            Icons.person,
                                            color: Color(0xFF9E9E9E),
                                          ),
                                        ),
                                ),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                castMember.name,
                                style: const TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w400,
                                  color: Color(0xFF212121),
                                  fontFamily: 'Poppins',
                                ),
                                textAlign: TextAlign.center,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  ),

                  const SizedBox(height: 20),
                ],
              ),
              ),
            ),
          ),
          ],
      ),
    );
  }

  Widget _buildDetailItem(String label, String value, {bool isHighlighted = false}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w400,
            color: Color(0xFF212121),
            fontFamily: 'Poppins',
          ),
        ),
        const SizedBox(height: 6),
        Container(
          padding: EdgeInsets.symmetric(
            horizontal: isHighlighted ? 12 : 0,
            vertical: isHighlighted ? 6 : 0,
          ),
          decoration: BoxDecoration(
            color: isHighlighted
                ? const Color(0xFFF5F5F5)
                : Colors.transparent,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Text(
            value,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w400,
              color: isHighlighted
                  ? const Color(0xFF212121)
                  : const Color(0xFF9E9E9E),
              fontFamily: 'Poppins',
            ),
          ),
        ),
      ],
    );
  }
}

