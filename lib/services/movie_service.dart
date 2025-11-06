import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/movie.dart';

class MovieService {
  // TMDB API key - you can get a free one from https://www.themoviedb.org/settings/api
  // For now, using a demo approach - you should replace this with your own API key
  static const String _apiKey = 'YOUR_API_KEY_HERE';
  static const String _baseUrl = 'https://api.themoviedb.org/3';

  // Get popular/top movies
  static Future<List<Movie>> getPopularMovies({int page = 1}) async {
    try {
      // Using a public endpoint that doesn't require API key for demo
      // For production, you'll need to get an API key from TMDB
      final response = await http.get(
        Uri.parse('$_baseUrl/movie/popular?api_key=$_apiKey&page=$page'),
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final List<dynamic> results = data['results'] ?? [];
        return results.map((json) => Movie.fromJson(json)).toList();
      } else {
        // If API key is not set, return sample data
        return _getSampleMovies();
      }
    } catch (e) {
      // Return sample data on error
      return _getSampleMovies();
    }
  }

  // Get movie details by ID
  static Future<MovieDetails?> getMovieDetails(int movieId) async {
    try {
      final response = await http.get(
        Uri.parse(
          '$_baseUrl/movie/$movieId?api_key=$_apiKey&append_to_response=credits',
        ),
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        return MovieDetails.fromJson(data);
      } else {
        // Return sample data based on movie ID
        return _getSampleMovieDetails(movieId);
      }
    } catch (e) {
      // Return sample data based on movie ID
      return _getSampleMovieDetails(movieId);
    }
  }

  // Sample movies for demo (when API key is not configured)
  static List<Movie> _getSampleMovies() {
    return [
      Movie(
        id: 152601,
        title: 'HER',
        overview:
            'In a near future, a lonely writer develops an unlikely relationship with an operating system designed to meet his every need.',
        posterPath: '/6Zv8dJjJ2vUx6Df0qQ8Y6v9Y6Zv.jpg',
        backdropPath: '/7a6Y7w4qVdL7Yb8u2X7Y6Zv9Y6Zv.jpg',
        voteAverage: 8.0,
        voteCount: 15000,
        releaseDate: '2013-12-18',
        genreIds: [18, 10749, 878],
      ),
      Movie(
        id: 384018,
        title: 'The Irishman',
        overview:
            'An aging hitman recalls his time with the mob and the relationship he shared with his friend Jimmy Hoffa.',
        posterPath: '/mb7wQv0adK3kjOUr9n93mANHhPJ.jpg',
        backdropPath: '/gXfT3J9z3lG7YkNbU9q2r4w2Z5Z.jpg',
        voteAverage: 7.8,
        voteCount: 5000,
        releaseDate: '2019-09-27',
        genreIds: [18, 80, 28],
      ),
      Movie(
        id: 550,
        title: 'Fight Club',
        overview:
            'An insomniac office worker and a devil-may-care soapmaker form an underground fight club.',
        posterPath: '/pB8BM7pdSp6B6Ih7QZ4DrQ3PmJK.jpg',
        backdropPath: '/87hTDiay2N2qWyX4amjuf2Z5Pjy.jpg',
        voteAverage: 8.4,
        voteCount: 25000,
        releaseDate: '1999-10-15',
        genreIds: [18],
      ),
      Movie(
        id: 27205,
        title: 'Inception',
        overview:
            'A thief who enters the dreams of others to steal secrets from their subconscious.',
        posterPath: '/oYuLEt3zVCKq57qu2F8dT7NIa6d.jpg',
        backdropPath: '/s3TBrRGB1iav7gFOCNx3H31MoES.jpg',
        voteAverage: 8.8,
        voteCount: 30000,
        releaseDate: '2010-07-16',
        genreIds: [28, 878],
      ),
      Movie(
        id: 13,
        title: 'Forrest Gump',
        overview:
            'The presidencies of Kennedy and Johnson, the Vietnam War, the Watergate scandal and other historical events unfold from the perspective of an Alabama man with an IQ of 75.',
        posterPath: '/arw2vcBve0OVzH1vnMZT5x0T9x9.jpg',
        backdropPath: '/h5Kv7e4X2N5H7Z4Q5Y6K8L9M0N1O2P3.jpg',
        voteAverage: 8.8,
        voteCount: 28000,
        releaseDate: '1994-07-06',
        genreIds: [18, 35, 10749],
      ),
      Movie(
        id: 278,
        title: 'The Shawshank Redemption',
        overview:
            'Two imprisoned men bond over a number of years, finding solace and eventual redemption through acts of common decency.',
        posterPath: '/9cqN61E9b7bZ3x3p1c1L5v9Y8Z7X6W5.jpg',
        backdropPath: '/v4K8K9L0M1N2O3P4Q5R6S7T8U9V0W1.jpg',
        voteAverage: 9.3,
        voteCount: 32000,
        releaseDate: '1994-09-23',
        genreIds: [18, 80],
      ),
      Movie(
        id: 155,
        title: 'The Dark Knight',
        overview:
            'When the menace known as the Joker wreaks havoc and chaos on the people of Gotham, Batman must accept one of the greatest psychological and physical tests of his ability to fight injustice.',
        posterPath: '/qJ2tW6WMUDux911r6m7haRef0WH.jpg',
        backdropPath: '/hBM3j0Q5K8L9M0N1O2P3Q4R5S6T7U8.jpg',
        voteAverage: 9.0,
        voteCount: 29000,
        releaseDate: '2008-07-18',
        genreIds: [28, 80, 18],
      ),
      Movie(
        id: 238,
        title: 'The Godfather',
        overview:
            'The aging patriarch of an organized crime dynasty transfers control of his clandestine empire to his reluctant son.',
        posterPath: '/3bhkrj58Vtu7enYsRolD1fZdja1.jpg',
        backdropPath: '/tmU7GeKVybMWFButWEGl2M4GeiP.jpg',
        voteAverage: 9.2,
        voteCount: 19000,
        releaseDate: '1972-03-24',
        genreIds: [18, 80],
      ),
      Movie(
        id: 424,
        title: 'Schindler\'s List',
        overview:
            'In German-occupied Poland during World War II, industrialist Oskar Schindler gradually becomes concerned for his Jewish workforce after witnessing their persecution by the Nazis.',
        posterPath: '/sF1U4EUQS8YHUYjNl3pMGNIQyr0.jpg',
        backdropPath: '/rSPw7tgCH9c6NqICZef4kZjFOQ5.jpg',
        voteAverage: 8.9,
        voteCount: 15000,
        releaseDate: '1993-12-15',
        genreIds: [18, 36, 10752],
      ),
      Movie(
        id: 496243,
        title: 'Parasite',
        overview:
            'All unemployed, Ki-taek and his family take peculiar interest in the wealthy Park family, and they scheme to become employed by the Parks by infiltrating their household.',
        posterPath: '/7IiTTgloJzvGI1TAYymCfbfl3vT.jpg',
        backdropPath: '/TU9NIjwzjoKPwQHoHshkFcQUCG.jpg',
        voteAverage: 8.5,
        voteCount: 18000,
        releaseDate: '2019-05-30',
        genreIds: [35, 18, 53],
      ),
      Movie(
        id: 429,
        title: 'The Good, the Bad and the Ugly',
        overview:
            'While the Civil War rages between the Union and the Confederacy, three men hunt for the fortune in gold buried in a remote cemetery.',
        posterPath: '/bX2xnavhMYjWDoZp1VM6VnU1xwe.jpg',
        backdropPath: '/s8Z3b3T3p1Q2R4S5T6U7V8W9X0Y1Z2.jpg',
        voteAverage: 8.8,
        voteCount: 14000,
        releaseDate: '1966-12-23',
        genreIds: [28, 37],
      ),
      Movie(
        id: 120,
        title: 'The Lord of the Rings: The Fellowship of the Ring',
        overview:
            'A meek Hobbit from the Shire and eight companions set out on a journey to destroy the powerful One Ring and save Middle-earth from the Dark Lord Sauron.',
        posterPath: '/6oom5QYQ2yQTMJIbnvbkBL9cHo6.jpg',
        backdropPath: '/aUPElv0B2a2SgU5Yf5z6K3Q5R6S7T8U9.jpg',
        voteAverage: 8.8,
        voteCount: 24000,
        releaseDate: '2001-12-19',
        genreIds: [12, 14, 28],
      ),
      Movie(
        id: 497,
        title: 'The Green Mile',
        overview:
            'The lives of guards on Death Row are affected by one of their charges: a black man accused of child murder and rape, yet who has a mysterious gift.',
        posterPath: '/velWPhVMQeQKcxggNEU8YmIo52R.jpg',
        backdropPath: '/b1K2N3O4P5Q6R7S8T9U0V1W2X3Y4Z5.jpg',
        voteAverage: 8.6,
        voteCount: 16000,
        releaseDate: '1999-12-10',
        genreIds: [14, 18, 80],
      ),
      Movie(
        id: 680,
        title: 'Pulp Fiction',
        overview:
            'The lives of two mob hitmen, a boxer, a gangster and his wife, and a pair of diner bandits intertwine in four tales of violence and redemption.',
        posterPath: '/d5iIlFn5s0ImszYzBPb8JPIfbXD.jpg',
        backdropPath: '/c1D2E3F4G5H6I7J8K9L0M1N2O3P4Q5.jpg',
        voteAverage: 8.9,
        voteCount: 26000,
        releaseDate: '1994-10-14',
        genreIds: [80, 18],
      ),
    ];
  }

  // Sample movie details based on movie ID
  static MovieDetails? _getSampleMovieDetails(int movieId) {
    switch (movieId) {
      case 152601:
        return _getHerMovieDetails();
      case 384018:
        return _getIrishmanMovieDetails();
      case 550:
        return _getFightClubMovieDetails();
      case 27205:
        return _getInceptionMovieDetails();
      case 13:
        return _getForrestGumpMovieDetails();
      case 278:
        return _getShawshankMovieDetails();
      case 155:
        return _getDarkKnightMovieDetails();
      case 238:
        return _getGodfatherMovieDetails();
      case 424:
        return _getSchindlerMovieDetails();
      case 496243:
        return _getParasiteMovieDetails();
      case 429:
        return _getGoodBadUglyMovieDetails();
      case 120:
        return _getLOTRMovieDetails();
      case 497:
        return _getGreenMileMovieDetails();
      case 680:
        return _getPulpFictionMovieDetails();
      default:
        return _getHerMovieDetails();
    }
  }

  // Sample movie details for HER
  static MovieDetails _getHerMovieDetails() {
    return MovieDetails(
      id: 152601,
      title: 'HER',
      overview:
          'In a near future, a lonely writer develops an unlikely relationship with an operating system designed to meet his every need.',
      posterPath: '/6Zv8dJjJ2vUx6Df0qQ8Y6v9Y6Zv.jpg',
      backdropPath: '/7a6Y7w4qVdL7Yb8u2X7Y6Zv9Y6Zv.jpg',
      voteAverage: 8.0,
      voteCount: 15000,
      releaseDate: '2013-12-18',
      genreIds: [18, 10749, 878],
      genresList: [
        Genre(id: 18, name: 'Drama'),
        Genre(id: 10749, name: 'Romance'),
        Genre(id: 53, name: 'Thriller'),
        Genre(id: 878, name: 'Sci-Fi'),
      ],
      credits: Credits(
        cast: [
          CastMember(
            id: 1812,
            name: 'Joaquin Phoenix',
            profilePath: '/3Tf0v1k5xjN1qjxqKf2Yj3g7r3z.jpg',
            character: 'Theodore Twombly',
          ),
          CastMember(
            id: 1136406,
            name: 'Spike Jonze',
            profilePath: '/3Tf0v1k5xjN1qjxqKf2Yj3g7r3z.jpg',
            character: 'Himself',
          ),
          CastMember(
            id: 1245,
            name: 'Scarlett Johansson',
            profilePath: '/3Tf0v1k5xjN1qjxqKf2Yj3g7r3z.jpg',
            character: 'Samantha (voice)',
          ),
          CastMember(
            id: 1136407,
            name: 'Rooney Mara',
            profilePath: '/3Tf0v1k5xjN1qjxqKf2Yj3g7r3z.jpg',
            character: 'Catherine',
          ),
          CastMember(
            id: 1136408,
            name: 'Olivia Wilde',
            profilePath: '/3Tf0v1k5xjN1qjxqKf2Yj3g7r3z.jpg',
            character: 'Blind Date',
          ),
        ],
        crew: [
          CrewMember(id: 1136406, name: 'Spike Jonze', job: 'Director'),
        ],
      ),
      runtime: 126,
      director: 'Spike Jonze',
    );
  }

  // Sample movie details for The Irishman
  static MovieDetails _getIrishmanMovieDetails() {
    return MovieDetails(
      id: 384018,
      title: 'The Irishman',
      overview:
          'An aging hitman recalls his time with the mob and the relationship he shared with his friend Jimmy Hoffa.',
      posterPath: '/mb7wQv0adK3kjOUr9n93mANHhPJ.jpg',
      backdropPath: '/gXfT3J9z3lG7YkNbU9q2r4w2Z5Z.jpg',
      voteAverage: 7.8,
      voteCount: 5000,
      releaseDate: '2019-09-27',
      genreIds: [18, 80, 28],
      genresList: [
        Genre(id: 18, name: 'Drama'),
        Genre(id: 80, name: 'Crime'),
        Genre(id: 28, name: 'Action'),
      ],
      credits: Credits(
        cast: [
          CastMember(
            id: 6193,
            name: 'Robert De Niro',
            profilePath: '/cT8htcckIuyI1Lqwt1CvD02ynTh.jpg',
            character: 'Frank Sheeran',
          ),
          CastMember(
            id: 6194,
            name: 'Al Pacino',
            profilePath: '/lYqC8Amj4owX05xQg5Yo7uUHgah.jpg',
            character: 'Jimmy Hoffa',
          ),
          CastMember(
            id: 6195,
            name: 'Joe Pesci',
            profilePath: '/iH5Y8K6g5q0SMJ5r0KqQ5q5q5q5.jpg',
            character: 'Russell Bufalino',
          ),
        ],
        crew: [
          CrewMember(id: 1032, name: 'Martin Scorsese', job: 'Director'),
        ],
      ),
      runtime: 209,
      director: 'Martin Scorsese',
    );
  }

  // Sample movie details for Fight Club
  static MovieDetails _getFightClubMovieDetails() {
    return MovieDetails(
      id: 550,
      title: 'Fight Club',
      overview:
          'An insomniac office worker and a devil-may-care soapmaker form an underground fight club.',
      posterPath: '/pB8BM7pdSp6B6Ih7QZ4DrQ3PmJK.jpg',
      backdropPath: '/87hTDiay2N2qWyX4amjuf2Z5Pjy.jpg',
      voteAverage: 8.4,
      voteCount: 25000,
      releaseDate: '1999-10-15',
      genreIds: [18],
      genresList: [
        Genre(id: 18, name: 'Drama'),
      ],
      credits: Credits(
        cast: [
          CastMember(
            id: 819,
            name: 'Edward Norton',
            profilePath: '/5XBzD5WuTyVQZeS4VI25z2moMeY.jpg',
            character: 'Narrator',
          ),
          CastMember(
            id: 287,
            name: 'Brad Pitt',
            profilePath: '/cckcYc2v0yh1tc9Qj6im7GK1yGH.jpg',
            character: 'Tyler Durden',
          ),
          CastMember(
            id: 1283,
            name: 'Helena Bonham Carter',
            profilePath: '/DDeITcCpnBf0SEIbGp55W5e2N4.jpg',
            character: 'Marla Singer',
          ),
        ],
        crew: [
          CrewMember(id: 1032, name: 'David Fincher', job: 'Director'),
        ],
      ),
      runtime: 139,
      director: 'David Fincher',
    );
  }

  // Sample movie details for Inception
  static MovieDetails _getInceptionMovieDetails() {
    return MovieDetails(
      id: 27205,
      title: 'Inception',
      overview:
          'A thief who enters the dreams of others to steal secrets from their subconscious.',
      posterPath: '/oYuLEt3zVCKq57qu2F8dT7NIa6d.jpg',
      backdropPath: '/s3TBrRGB1iav7gFOCNx3H31MoES.jpg',
      voteAverage: 8.8,
      voteCount: 30000,
      releaseDate: '2010-07-16',
      genreIds: [28, 878],
      genresList: [
        Genre(id: 28, name: 'Action'),
        Genre(id: 878, name: 'Sci-Fi'),
      ],
      credits: Credits(
        cast: [
          CastMember(
            id: 1813,
            name: 'Leonardo DiCaprio',
            profilePath: '/5Brc5dLifH3UInk3wUaCuGXbCYa.jpg',
            character: 'Dom Cobb',
          ),
          CastMember(
            id: 6193,
            name: 'Marion Cotillard',
            profilePath: '/7JDROXsxbp7UgNCNKvxw7C6YsaV.jpg',
            character: 'Mal',
          ),
          CastMember(
            id: 6194,
            name: 'Tom Hardy',
            profilePath: '/bYTHpXJjDjcoqjUqL0ZuvEXCTmE.jpg',
            character: 'Eames',
          ),
        ],
        crew: [
          CrewMember(id: 1032, name: 'Christopher Nolan', job: 'Director'),
        ],
      ),
      runtime: 148,
      director: 'Christopher Nolan',
    );
  }

  // Sample movie details for Forrest Gump
  static MovieDetails _getForrestGumpMovieDetails() {
    return MovieDetails(
      id: 13,
      title: 'Forrest Gump',
      overview:
          'The presidencies of Kennedy and Johnson, the Vietnam War, the Watergate scandal and other historical events unfold from the perspective of an Alabama man with an IQ of 75.',
      posterPath: '/arw2vcBve0OVzH1vnMZT5x0T9x9.jpg',
      backdropPath: '/h5Kv7e4X2N5H7Z4Q5Y6K8L9M0N1O2P3.jpg',
      voteAverage: 8.8,
      voteCount: 28000,
      releaseDate: '1994-07-06',
      genreIds: [18, 35, 10749],
      genresList: [
        Genre(id: 18, name: 'Drama'),
        Genre(id: 35, name: 'Comedy'),
        Genre(id: 10749, name: 'Romance'),
      ],
      credits: Credits(
        cast: [
          CastMember(
            id: 31,
            name: 'Tom Hanks',
            profilePath: '/pQFoyx7rp09CJTAbjFcUVc2j1hb.jpg',
            character: 'Forrest Gump',
          ),
          CastMember(
            id: 1813,
            name: 'Robin Wright',
            profilePath: '/rAgLv1CmF7n5IS13nqxqPxZjcT9.jpg',
            character: 'Jenny Curran',
          ),
          CastMember(
            id: 6193,
            name: 'Gary Sinise',
            profilePath: '/b5YqJ3zqK6N5oP6o2pZ2pZ2pZ2p.jpg',
            character: 'Lieutenant Dan Taylor',
          ),
        ],
        crew: [
          CrewMember(id: 1032, name: 'Robert Zemeckis', job: 'Director'),
        ],
      ),
      runtime: 142,
      director: 'Robert Zemeckis',
    );
  }

  // Sample movie details for The Shawshank Redemption
  static MovieDetails _getShawshankMovieDetails() {
    return MovieDetails(
      id: 278,
      title: 'The Shawshank Redemption',
      overview:
          'Two imprisoned men bond over a number of years, finding solace and eventual redemption through acts of common decency.',
      posterPath: '/9cqN61E9b7bZ3x3p1c1L5v9Y8Z7X6W5.jpg',
      backdropPath: '/v4K8K9L0M1N2O3P4Q5R6S7T8U9V0W1.jpg',
      voteAverage: 9.3,
      voteCount: 32000,
      releaseDate: '1994-09-23',
      genreIds: [18, 80],
      genresList: [
        Genre(id: 18, name: 'Drama'),
        Genre(id: 80, name: 'Crime'),
      ],
      credits: Credits(
        cast: [
          CastMember(
            id: 31,
            name: 'Tim Robbins',
            profilePath: '/A85WIRIKVsD2DenUSv4Bc3i6vW.jpg',
            character: 'Andy Dufresne',
          ),
          CastMember(
            id: 1813,
            name: 'Morgan Freeman',
            profilePath: '/oGtQrDFieLp88KAcYEeKfv43nzL.jpg',
            character: 'Ellis Boyd Redding',
          ),
        ],
        crew: [
          CrewMember(id: 1032, name: 'Frank Darabont', job: 'Director'),
        ],
      ),
      runtime: 142,
      director: 'Frank Darabont',
    );
  }

  // Sample movie details for The Dark Knight
  static MovieDetails _getDarkKnightMovieDetails() {
    return MovieDetails(
      id: 155,
      title: 'The Dark Knight',
      overview:
          'When the menace known as the Joker wreaks havoc and chaos on the people of Gotham, Batman must accept one of the greatest psychological and physical tests of his ability to fight injustice.',
      posterPath: '/qJ2tW6WMUDux911r6m7haRef0WH.jpg',
      backdropPath: '/hBM3j0Q5K8L9M0N1O2P3Q4R5S6T7U8.jpg',
      voteAverage: 9.0,
      voteCount: 29000,
      releaseDate: '2008-07-18',
      genreIds: [28, 80, 18],
      genresList: [
        Genre(id: 28, name: 'Action'),
        Genre(id: 80, name: 'Crime'),
        Genre(id: 18, name: 'Drama'),
      ],
      credits: Credits(
        cast: [
          CastMember(
            id: 1813,
            name: 'Christian Bale',
            profilePath: '/3qx2Cr40QZz3gqK8lGqYvC5l7rY.jpg',
            character: 'Bruce Wayne / Batman',
          ),
          CastMember(
            id: 1136406,
            name: 'Heath Ledger',
            profilePath: '/5Yh3n1i8f7p5P5P5P5P5P5P5P5P5.jpg',
            character: 'Joker',
          ),
          CastMember(
            id: 1812,
            name: 'Aaron Eckhart',
            profilePath: '/5Yh3n1i8f7p5P5P5P5P5P5P5P5.jpg',
            character: 'Harvey Dent',
          ),
        ],
        crew: [
          CrewMember(id: 1032, name: 'Christopher Nolan', job: 'Director'),
        ],
      ),
      runtime: 152,
      director: 'Christopher Nolan',
    );
  }

  // Sample movie details for The Godfather
  static MovieDetails _getGodfatherMovieDetails() {
    return MovieDetails(
      id: 238,
      title: 'The Godfather',
      overview:
          'The aging patriarch of an organized crime dynasty transfers control of his clandestine empire to his reluctant son.',
      posterPath: '/3bhkrj58Vtu7enYsRolD1fZdja1.jpg',
      backdropPath: '/tmU7GeKVybMWFButWEGl2M4GeiP.jpg',
      voteAverage: 9.2,
      voteCount: 19000,
      releaseDate: '1972-03-24',
      genreIds: [18, 80],
      genresList: [
        Genre(id: 18, name: 'Drama'),
        Genre(id: 80, name: 'Crime'),
      ],
      credits: Credits(
        cast: [
          CastMember(
            id: 6193,
            name: 'Marlon Brando',
            profilePath: '/5Yh3n1i8f7p5P5P5P5P5P5P5P5.jpg',
            character: 'Don Vito Corleone',
          ),
          CastMember(
            id: 6194,
            name: 'Al Pacino',
            profilePath: '/lYqC8Amj4owX05xQg5Yo7uUHgah.jpg',
            character: 'Michael Corleone',
          ),
          CastMember(
            id: 6195,
            name: 'James Caan',
            profilePath: '/5Yh3n1i8f7p5P5P5P5P5P5P5.jpg',
            character: 'Sonny Corleone',
          ),
        ],
        crew: [
          CrewMember(id: 1032, name: 'Francis Ford Coppola', job: 'Director'),
        ],
      ),
      runtime: 175,
      director: 'Francis Ford Coppola',
    );
  }

  // Sample movie details for Schindler's List
  static MovieDetails _getSchindlerMovieDetails() {
    return MovieDetails(
      id: 424,
      title: 'Schindler\'s List',
      overview:
          'In German-occupied Poland during World War II, industrialist Oskar Schindler gradually becomes concerned for his Jewish workforce after witnessing their persecution by the Nazis.',
      posterPath: '/sF1U4EUQS8YHUYjNl3pMGNIQyr0.jpg',
      backdropPath: '/rSPw7tgCH9c6NqICZef4kZjFOQ5.jpg',
      voteAverage: 8.9,
      voteCount: 15000,
      releaseDate: '1993-12-15',
      genreIds: [18, 36, 10752],
      genresList: [
        Genre(id: 18, name: 'Drama'),
        Genre(id: 36, name: 'History'),
        Genre(id: 10752, name: 'War'),
      ],
      credits: Credits(
        cast: [
          CastMember(
            id: 31,
            name: 'Liam Neeson',
            profilePath: '/5Yh3n1i8f7p5P5P5P5P5P5P5P5.jpg',
            character: 'Oskar Schindler',
          ),
          CastMember(
            id: 1813,
            name: 'Ben Kingsley',
            profilePath: '/5Yh3n1i8f7p5P5P5P5P5P5P5.jpg',
            character: 'Itzhak Stern',
          ),
        ],
        crew: [
          CrewMember(id: 1032, name: 'Steven Spielberg', job: 'Director'),
        ],
      ),
      runtime: 195,
      director: 'Steven Spielberg',
    );
  }

  // Sample movie details for Parasite
  static MovieDetails _getParasiteMovieDetails() {
    return MovieDetails(
      id: 496243,
      title: 'Parasite',
      overview:
          'All unemployed, Ki-taek and his family take peculiar interest in the wealthy Park family, and they scheme to become employed by the Parks by infiltrating their household.',
      posterPath: '/7IiTTgloJzvGI1TAYymCfbfl3vT.jpg',
      backdropPath: '/TU9NIjwzjoKPwQHoHshkFcQUCG.jpg',
      voteAverage: 8.5,
      voteCount: 18000,
      releaseDate: '2019-05-30',
      genreIds: [35, 18, 53],
      genresList: [
        Genre(id: 35, name: 'Comedy'),
        Genre(id: 18, name: 'Drama'),
        Genre(id: 53, name: 'Thriller'),
      ],
      credits: Credits(
        cast: [
          CastMember(
            id: 1812,
            name: 'Song Kang-ho',
            profilePath: '/5Yh3n1i8f7p5P5P5P5P5P5P5P5.jpg',
            character: 'Kim Ki-taek',
          ),
          CastMember(
            id: 1136406,
            name: 'Lee Sun-kyun',
            profilePath: '/5Yh3n1i8f7p5P5P5P5P5P5P5.jpg',
            character: 'Park Dong-ik',
          ),
        ],
        crew: [
          CrewMember(id: 1032, name: 'Bong Joon-ho', job: 'Director'),
        ],
      ),
      runtime: 132,
      director: 'Bong Joon-ho',
    );
  }

  // Sample movie details for The Good, the Bad and the Ugly
  static MovieDetails _getGoodBadUglyMovieDetails() {
    return MovieDetails(
      id: 429,
      title: 'The Good, the Bad and the Ugly',
      overview:
          'While the Civil War rages between the Union and the Confederacy, three men hunt for the fortune in gold buried in a remote cemetery.',
      posterPath: '/bX2xnavhMYjWDoZp1VM6VnU1xwe.jpg',
      backdropPath: '/s8Z3b3T3p1Q2R4S5T6U7V8W9X0Y1Z2.jpg',
      voteAverage: 8.8,
      voteCount: 14000,
      releaseDate: '1966-12-23',
      genreIds: [28, 37],
      genresList: [
        Genre(id: 28, name: 'Action'),
        Genre(id: 37, name: 'Western'),
      ],
      credits: Credits(
        cast: [
          CastMember(
            id: 1812,
            name: 'Clint Eastwood',
            profilePath: '/5Yh3n1i8f7p5P5P5P5P5P5P5P5.jpg',
            character: 'Blondie',
          ),
          CastMember(
            id: 1136406,
            name: 'Eli Wallach',
            profilePath: '/5Yh3n1i8f7p5P5P5P5P5P5P5.jpg',
            character: 'Tuco',
          ),
        ],
        crew: [
          CrewMember(id: 1032, name: 'Sergio Leone', job: 'Director'),
        ],
      ),
      runtime: 178,
      director: 'Sergio Leone',
    );
  }

  // Sample movie details for The Lord of the Rings
  static MovieDetails _getLOTRMovieDetails() {
    return MovieDetails(
      id: 120,
      title: 'The Lord of the Rings: The Fellowship of the Ring',
      overview:
          'A meek Hobbit from the Shire and eight companions set out on a journey to destroy the powerful One Ring and save Middle-earth from the Dark Lord Sauron.',
      posterPath: '/6oom5QYQ2yQTMJIbnvbkBL9cHo6.jpg',
      backdropPath: '/aUPElv0B2a2SgU5Yf5z6K3Q5R6S7T8U9.jpg',
      voteAverage: 8.8,
      voteCount: 24000,
      releaseDate: '2001-12-19',
      genreIds: [12, 14, 28],
      genresList: [
        Genre(id: 12, name: 'Adventure'),
        Genre(id: 14, name: 'Fantasy'),
        Genre(id: 28, name: 'Action'),
      ],
      credits: Credits(
        cast: [
          CastMember(
            id: 1812,
            name: 'Elijah Wood',
            profilePath: '/5Yh3n1i8f7p5P5P5P5P5P5P5P5.jpg',
            character: 'Frodo Baggins',
          ),
          CastMember(
            id: 1136406,
            name: 'Ian McKellen',
            profilePath: '/5Yh3n1i8f7p5P5P5P5P5P5P5.jpg',
            character: 'Gandalf',
          ),
        ],
        crew: [
          CrewMember(id: 1032, name: 'Peter Jackson', job: 'Director'),
        ],
      ),
      runtime: 178,
      director: 'Peter Jackson',
    );
  }

  // Sample movie details for The Green Mile
  static MovieDetails _getGreenMileMovieDetails() {
    return MovieDetails(
      id: 497,
      title: 'The Green Mile',
      overview:
          'The lives of guards on Death Row are affected by one of their charges: a black man accused of child murder and rape, yet who has a mysterious gift.',
      posterPath: '/velWPhVMQeQKcxggNEU8YmIo52R.jpg',
      backdropPath: '/b1K2N3O4P5Q6R7S8T9U0V1W2X3Y4Z5.jpg',
      voteAverage: 8.6,
      voteCount: 16000,
      releaseDate: '1999-12-10',
      genreIds: [14, 18, 80],
      genresList: [
        Genre(id: 14, name: 'Fantasy'),
        Genre(id: 18, name: 'Drama'),
        Genre(id: 80, name: 'Crime'),
      ],
      credits: Credits(
        cast: [
          CastMember(
            id: 31,
            name: 'Tom Hanks',
            profilePath: '/pQFoyx7rp09CJTAbjFcUVc2j1hb.jpg',
            character: 'Paul Edgecomb',
          ),
          CastMember(
            id: 1813,
            name: 'Michael Clarke Duncan',
            profilePath: '/5Yh3n1i8f7p5P5P5P5P5P5P5P5.jpg',
            character: 'John Coffey',
          ),
        ],
        crew: [
          CrewMember(id: 1032, name: 'Frank Darabont', job: 'Director'),
        ],
      ),
      runtime: 189,
      director: 'Frank Darabont',
    );
  }

  // Sample movie details for Pulp Fiction
  static MovieDetails _getPulpFictionMovieDetails() {
    return MovieDetails(
      id: 680,
      title: 'Pulp Fiction',
      overview:
          'The lives of two mob hitmen, a boxer, a gangster and his wife, and a pair of diner bandits intertwine in four tales of violence and redemption.',
      posterPath: '/d5iIlFn5s0ImszYzBPb8JPIfbXD.jpg',
      backdropPath: '/c1D2E3F4G5H6I7J8K9L0M1N2O3P4Q5.jpg',
      voteAverage: 8.9,
      voteCount: 26000,
      releaseDate: '1994-10-14',
      genreIds: [80, 18],
      genresList: [
        Genre(id: 80, name: 'Crime'),
        Genre(id: 18, name: 'Drama'),
      ],
      credits: Credits(
        cast: [
          CastMember(
            id: 287,
            name: 'John Travolta',
            profilePath: '/5Yh3n1i8f7p5P5P5P5P5P5P5P5.jpg',
            character: 'Vincent Vega',
          ),
          CastMember(
            id: 1813,
            name: 'Samuel L. Jackson',
            profilePath: '/5Yh3n1i8f7p5P5P5P5P5P5P5.jpg',
            character: 'Jules Winnfield',
          ),
          CastMember(
            id: 1812,
            name: 'Uma Thurman',
            profilePath: '/5Yh3n1i8f7p5P5P5P5P5P5P5.jpg',
            character: 'Mia Wallace',
          ),
        ],
        crew: [
          CrewMember(id: 1032, name: 'Quentin Tarantino', job: 'Director'),
        ],
      ),
      runtime: 154,
      director: 'Quentin Tarantino',
    );
  }
}

