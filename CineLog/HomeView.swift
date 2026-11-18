import SwiftUI
import FirebaseAuth

struct HomeView: View {
    @EnvironmentObject var authViewModel: AuthViewModel
    let movies = sampleMovies
    
    var body: some View {
        NavigationStack {
            List {
                Section(header: Text("Signed in as \(Auth.auth().currentUser?.email ?? "User")")) {
                    ForEach(movies) { movie in
                        NavigationLink(destination: MovieDetailView(movie: movie)) {
                            HStack {
                                VStack(alignment: .leading) {
                                    Text(movie.title)
                                        .font(.headline)
                                    Text(movie.year)
                                        .font(.subheadline)
                                        .foregroundColor(.secondary)
                                }
                                Spacer()
                                Text(String(repeating: "★", count: movie.rating))
                                    .foregroundColor(.orange)
                            }
                        }
                    }
                }
            }
            .navigationTitle("My Watchlist")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Log Out", role: .destructive) {
                        authViewModel.signOut()
                    }
                }
            }
        }
    }
}

struct MovieDetailView: View {
    let movie: Movie
    
    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text(movie.title)
                .font(.largeTitle)
                .bold()
            
            HStack {
                Text(movie.year)
                    .foregroundColor(.secondary)
                Spacer()
                Text(String(repeating: "★", count: movie.rating))
                    .foregroundColor(.orange)
            }
            .font(.title3)
            
            Divider()
            
            Text("Personal Review")
                .font(.headline)
            
            Text(movie.review)
                .font(.body)
            
            Spacer()
        }
        .padding()
        .navigationTitle("Details")
        .navigationBarTitleDisplayMode(.inline)
    }
}
