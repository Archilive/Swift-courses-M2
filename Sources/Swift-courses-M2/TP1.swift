
func execTP1() {
  var movies: [(title: String, year: Int, rating: Double, genre: String)] = [
    (title: "Inception", year: 2010, rating: 8.8, genre: "Sci-Fi"),
    (title: "The Dark Knight", year: 2008, rating: 9.0, genre: "Action"),
    (title: "Pulp Fiction", year: 1994, rating: 8.9, genre: "Crime"),
    (title: "The Shawshank Redemption", year: 1994, rating: 9.3, genre: "Drama"),
    (title: "Forrest Gump", year: 1994, rating: 8.8, genre: "Drama"),
    (title: "Fight Club", year: 1999, rating: 8.8, genre: "Drama"),
    (title: "The Godfather", year: 1972, rating: 9.2, genre: "Crime"),
    (title: "Schindler's List", year: 1993, rating: 8.9, genre: "Biography"),
    (title: "The Lord of the Rings: The Return of the King", year: 2003, rating: 8.9, genre: "Fantasy")
  ]

  func displayMovie(_ movie: (title: String, year: Int, rating: Double, genre: String)) {
    print("📽️", movie.title, "(\(movie.year)) - \(movie.genre) \n⭐ Rating: \(movie.rating)/10")
  }

  func addMovie(title: String, year: Int, rating: Double, genre: String, to movies: inout [(title: String, year: Int, rating: Double, genre: String)]) {
    let newMovie = (title: title, year: year, rating: rating, genre: genre)
    movies.append(newMovie)
  }

  func findMovie(byTitle title: String, in movies: [(title: String, year: Int, rating: Double, genre: String)]) -> (title: String, year: Int, rating: Double, genre: String)? {
    for movie in movies {
      if movie.title.lowercased() == title.lowercased() {
        return movie
      }
    }
    return nil
  }

  func filterMovies(_ movies: [(title: String, year: Int, rating: Double, genre: String)], matching criteria: ((title: String, year: Int, rating: Double, genre: String)) -> Bool) -> [(title: String, year: Int, rating: Double, genre: String)] {
  return movies.filter { criteria($0) }
  }

  func getUniqueGenres(from movies: [(title: String, year: Int, rating: Double, genre: String)]) -> Set<String> {
    return Set(movies.map { $0.genre })
  }

  func averageRating(of movies: [(title: String, year: Int, rating: Double, genre: String)]) -> Double {
    let totalRating = movies.map { $0.rating }.reduce(0, +)
    return movies.isEmpty ? 0 : totalRating / Double(movies.count)
  }

  func bestMovie(in movies: [(title: String, year: Int, rating: Double, genre: String)]) -> (title: String, year: Int, rating: Double, genre: String)? {
    return movies.max(by: { $0.rating < $1.rating })
  }

  func moviesByDecade(_ movies: [(title: String, year: Int, rating: Double, genre: String)]) -> [String: [(title: String, year: Int, rating: Double, genre: String)]] {
    var moviesByDecade: [String: [(title: String, year: Int, rating: Double, genre: String)]] = [:]
    for movie in movies {
      let decade = "\(movie.year / 10 * 10)s"
      moviesByDecade[decade, default: []].append(movie)
    }
    return moviesByDecade
  }

  func displayMenu() {
    print("=== 🎬 Movie Manager ===")
    print("1. Afficher tous les films")
    print("2. Rechercher un film")
    print("3. Filtrer par genre")
    print("4. Afficher les statistiques")
    print("5. Ajouter un film")
    print("6. Quitter")
  }

  func runApp() {
    displayMenu()
    var choice: Int?
    repeat {
      print("Veuillez entrer votre choix (1-6) : ", terminator: "")
      if let input = readLine(), let selectedChoice = Int(input), (1...6).contains(selectedChoice) {
        choice = selectedChoice
        switch choice {
        case 1:
          print("Affichage de tous les films...")
          for movie in movies {
            displayMovie(movie)
            print("-----")
          }
        case 2:
          print("Veuillez entrer le titre du film : ", terminator: "")
          if let title = readLine() {
            if let movie = findMovie(byTitle: title, in: movies) {
              displayMovie(movie)
            } else {
              print("Film non trouvé")
            }
          }
        case 3:
          print("Veuillez entrer le genre : ", terminator: "")
          if let genre = readLine() {
            let filteredMovies = filterMovies(movies) { $0.genre.lowercased() == genre.lowercased() }
            if filteredMovies.isEmpty {
              print("Aucun film trouvé pour le genre \(genre)")
            } else {
              for movie in filteredMovies {
                displayMovie(movie)
                print("-----")
              }
            }
          }
        case 4:
          print("Affichage des statistiques...")
          let avgRating = averageRating(of: movies)
          print("⭐ Note moyenne de tous les films : \(avgRating)/10")
          if let best = bestMovie(in: movies) {
            print("Meilleur film : \(best.title) (\(best.year)) - \(best.rating)/10")
          }
        case 5:
          print("Veuillez entrer le titre du film : ", terminator: "")
          let title = readLine() ?? "Untitled"
          print("Veuillez entrer l'année de sortie : ", terminator: "")
          let year = Int(readLine() ?? "") ?? 2000
          print("Veuillez entrer la note (0.0 - 10.0) : ", terminator: "")
          let rating = Double(readLine() ?? "") ?? 5.0
          print("Veuillez entrer le genre : ", terminator: "")
          let genre = readLine() ?? "Unknown"
          addMovie(title: title, year: year, rating: rating, genre: genre, to: &movies)
        case 6:
          print("Quitter l'application. Au revoir!")
        
        default:
          break
        }
      } else {
        print("Veuillez réessayer.")
      }
    } while choice != 6
  }

  func exportToCSV(_ movies: [(title: String, year: Int, rating: Double, genre: String)]) -> String {
    var csv = "Title,Year,Rating,Genre\n"
    for movie in movies {
      csv += "\"\(movie.title)\",\(movie.year),\(movie.rating),\"\(movie.genre)\"\n"
    }
    return csv 
  }

  print("All Movies:")
  for movie in movies {
    displayMovie(movie)
    print("-----")
  }

  print("addMovie Example:")
  addMovie(title: "The Matrix", year: 1999, rating: 8.7, genre: "Sci-Fi", to: &movies)
  displayMovie(movies.last!)
  print("-----")

  print("findMovie Example:")
  if let movie = findMovie(byTitle: "inception", in: movies) {
    displayMovie(movie)
    print("-----")
  } else {
    print("Film non trouvé")
    print("-----")
  }

  print("filterMovies Example:")
  let sciFiMovies = filterMovies(movies) { $0.genre == "Sci-Fi" }
  let recentMovies = filterMovies(movies) { $0.year >= 2015 }
  let topRated = filterMovies(movies) { $0.rating >= 8.0 }

  print("\nSci-Fi Movies:")
  if sciFiMovies.isEmpty {
    print("Aucun film Sci-Fi trouvé")
  } else {
    for movie in sciFiMovies { displayMovie(movie); print("-----") }
  }

  print("\nRecent Movies (year >= 2015):")
  if recentMovies.isEmpty {
    print("Aucun film récent trouvé")
  } else {
    for movie in recentMovies { displayMovie(movie); print("-----") }
  }

  print("\nTop Rated Movies (rating >= 8.0):")
  if topRated.isEmpty {
    print("Aucun film très bien noté trouvé")
  } else {
    for movie in topRated { displayMovie(movie); print("-----") }
  }

  print("Unique Genres:")
  let uniqueGenres = getUniqueGenres(from: movies)
  for genre in uniqueGenres {
    print("• \(genre)")
  }

  print("Average Rating of All Movies:")
  let avgRating = averageRating(of: movies)
  print(avgRating)

  print("Best Movie:")
  if let best = bestMovie(in: movies) {
    displayMovie(best)
  } else {
    print("No movies available")
  }

  print("Movies by Decade:")
  let moviesDecadeDict = moviesByDecade(movies)
  for (decade, moviesInDecade) in moviesDecadeDict {
    print("\(decade):")
    for movie in moviesInDecade {
      displayMovie(movie)
      print("-----")
    }
  }

  print("\nExporting to CSV...")
  print(exportToCSV(movies))
  
  runApp()

  saveCSV(movies, to: "movies.csv")

}