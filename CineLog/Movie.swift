import Foundation

struct Movie: Identifiable {
    let id = UUID()
    let title: String
    let year: String
    let rating: Int
    let review: String
}

let sampleMovies = [
    Movie(title: "The Northman", year: "2022", rating: 4, review: "A masterclass in storytelling and direction."),
    Movie(title: "Gravity", year: "2013", rating: 4, review: "A masterclass in storytelling and direction."),
    Movie(title: "The Shining", year: "1980", rating: 5, review: "A masterclass in storytelling and direction."),
    Movie(title: "The Godfather Part II", year: "1974", rating: 5, review: "A masterclass in storytelling and direction."),
    Movie(title: "The Godfather", year: "1972", rating: 5, review: "A masterclass in storytelling and direction."),
    Movie(title: "The Shawshank Redemption", year: "1994", rating: 5, review: "A masterclass in storytelling and direction."),
    Movie(title: "Nacho Libre", year: "2006", rating: 5, review: "A masterclass in storytelling and direction."),
    Movie(title: "Movie 43", year: "2013", rating: 1, review: "A truly awful movie."),
]
