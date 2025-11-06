class Movie {
  final int id;
  final String title;
  final String overview;
  final String? posterPath;
  final String? backdropPath;
  final double voteAverage;
  final int voteCount;
  final String releaseDate;
  final List<int> genreIds;
  final List<String> genres;
  final int? runtime;
  final String? director;
  final List<CastMember> cast;

  Movie({
    required this.id,
    required this.title,
    required this.overview,
    this.posterPath,
    this.backdropPath,
    required this.voteAverage,
    required this.voteCount,
    required this.releaseDate,
    required this.genreIds,
    this.genres = const [],
    this.runtime,
    this.director,
    this.cast = const [],
  });

  factory Movie.fromJson(Map<String, dynamic> json) {
    return Movie(
      id: json['id'] ?? 0,
      title: json['title'] ?? '',
      overview: json['overview'] ?? '',
      posterPath: json['poster_path'],
      backdropPath: json['backdrop_path'],
      voteAverage: (json['vote_average'] ?? 0.0).toDouble(),
      voteCount: json['vote_count'] ?? 0,
      releaseDate: json['release_date'] ?? '',
      genreIds: (json['genre_ids'] as List<dynamic>?)
              ?.map((e) => e as int)
              .toList() ??
          [],
    );
  }

  String get posterUrl => posterPath != null
      ? 'https://image.tmdb.org/t/p/w500$posterPath'
      : '';

  String get backdropUrl {
    if (backdropPath != null && backdropPath!.isNotEmpty) {
      // Use TMDB URL format
      return 'https://image.tmdb.org/t/p/w780$backdropPath';
    }
    // Fallback to Picsum Photos with movie ID as seed for consistent images
    // This provides reliable placeholder images that work
    return 'https://picsum.photos/seed/$id/780/400';
  }

  String get formattedRuntime {
    if (runtime == null) return '';
    final hours = runtime! ~/ 60;
    final minutes = runtime! % 60;
    return '${hours}h ${minutes}min';
  }
}

class CastMember {
  final int id;
  final String name;
  final String? profilePath;
  final String? character;

  CastMember({
    required this.id,
    required this.name,
    this.profilePath,
    this.character,
  });

  factory CastMember.fromJson(Map<String, dynamic> json) {
    return CastMember(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      profilePath: json['profile_path'],
      character: json['character'],
    );
  }

  String get profileUrl => profilePath != null
      ? 'https://image.tmdb.org/t/p/w185$profilePath'
      : '';
}

class MovieDetails extends Movie {
  final List<Genre> genresList;
  final Credits credits;

  MovieDetails({
    required super.id,
    required super.title,
    required super.overview,
    super.posterPath,
    super.backdropPath,
    required super.voteAverage,
    required super.voteCount,
    required super.releaseDate,
    required super.genreIds,
    required this.genresList,
    required this.credits,
    super.runtime,
    super.director,
  }) : super(
          genres: genresList.map((g) => g.name).toList(),
          cast: credits.cast,
        );

  factory MovieDetails.fromJson(Map<String, dynamic> json) {
    final genresList = (json['genres'] as List<dynamic>?)
            ?.map((e) => Genre.fromJson(e))
            .toList() ??
        [];
    final credits = Credits.fromJson(json['credits'] ?? {});
    final director = credits.crew
        .firstWhere(
          (person) => person.job == 'Director',
          orElse: () => CrewMember(id: 0, name: '', job: ''),
        )
        .name;

    return MovieDetails(
      id: json['id'] ?? 0,
      title: json['title'] ?? '',
      overview: json['overview'] ?? '',
      posterPath: json['poster_path'],
      backdropPath: json['backdrop_path'],
      voteAverage: (json['vote_average'] ?? 0.0).toDouble(),
      voteCount: json['vote_count'] ?? 0,
      releaseDate: json['release_date'] ?? '',
      genreIds: [],
      genresList: genresList,
      credits: credits,
      runtime: json['runtime'],
      director: director.isEmpty ? null : director,
    );
  }
}

class Genre {
  final int id;
  final String name;

  Genre({required this.id, required this.name});

  factory Genre.fromJson(Map<String, dynamic> json) {
    return Genre(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
    );
  }
}

class Credits {
  final List<CastMember> cast;
  final List<CrewMember> crew;

  Credits({required this.cast, required this.crew});

  factory Credits.fromJson(Map<String, dynamic> json) {
    final cast = (json['cast'] as List<dynamic>?)
            ?.map((e) => CastMember.fromJson(e))
            .toList() ??
        [];
    final crew = (json['crew'] as List<dynamic>?)
            ?.map((e) => CrewMember.fromJson(e))
            .toList() ??
        [];
    return Credits(cast: cast, crew: crew);
  }
}

class CrewMember {
  final int id;
  final String name;
  final String job;

  CrewMember({
    required this.id,
    required this.name,
    required this.job,
  });

  factory CrewMember.fromJson(Map<String, dynamic> json) {
    return CrewMember(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      job: json['job'] ?? '',
    );
  }
}


