# MovieList 🎬

A modern iOS app for browsing popular movies and managing your favorites. Built with UIKit and SwiftUI, powered by The Movie Database (TMDB) API.


## Overview

MovieList is an iOS application that allows users to discover popular movies, search through a vast database of films, view detailed information, and save their favorite movies for later. The app demonstrates a hybrid architecture combining UIKit view controllers with SwiftUI components for a modern and efficient user experience.

## Features

- **🎥 Browse Popular Movies**: Discover trending and popular movies from TMDB
- **🔍 Movie Search**: Search for any movie by title with real-time results
- **📱 Movie Details**: View comprehensive information including:
  - Movie poster and backdrop images
  - Overview and description
  - Release date
  - User ratings (vote average and count)
- **❤️ Favorites Management**: Save and manage your favorite movies locally
- **📊 Tab Navigation**: Easy switching between Movies and Favorites tabs
- **🖼️ Async Image Loading**: Smooth image loading with loading indicators and fallbacks
- **🎨 Hybrid UI**: UIKit for navigation with SwiftUI components for modern views

## Requirements

- iOS 15.0+
- Xcode 13.0+
- Swift 5.5+
- TMDB API Token (included)

## Installation

1. Clone the repository:
```bash
git clone https://github.com/felipeamodio/movielist-app.git
```

2. Open the project in Xcode:
```bash
cd movielist-app
open MovieList.xcodeproj
```

3. Build and run the project on your simulator or device

## Usage

### Browsing Movies
1. Launch the app to see the **Movies** tab with popular movies
2. Scroll through the list to discover trending films
3. Tap on any movie to view detailed information

### Searching for Movies
1. Pull down on the movies list to reveal the search bar
2. Type the name of any movie you want to find
3. Results update in real-time as you type
4. Tap on a search result to view details

### Managing Favorites
1. In the movie detail view, tap the **heart icon** to add/remove from favorites
2. Switch to the **Favorites** tab to see all saved movies
3. Swipe left on any favorite to remove it from the list
4. Tap on any favorite to view its details again

## Code Structure

```
MovieList/
├── ViewControllers/
│   ├── MainTabBarController.swift          # Tab bar controller for app navigation
│   ├── MainListViewController.swift        # Popular movies list with search
│   ├── FavoritesViewController.swift       # Favorites management
│   └── MovieDetailViewController.swift     # Movie details view
├── ViewModels/
│   ├── MainListViewModel.swift             # Business logic for movie list
│   ├── FavoritesViewModel.swift            # Favorites management logic
│   └── MovieDetailViewModel.swift          # Movie detail logic
├── Views/
│   ├── MovieUITableViewCell.swift          # UIKit cell with SwiftUI content
│   └── MovieCellView.swift                 # SwiftUI movie cell component
├── Networking/
│   ├── NetworkManager.swift                # Generic network layer
│   ├── API.swift                           # API endpoint configuration
│   └── APIMethod.swift                     # HTTP method enum
├── Managers/
│   └── FavoritesManager.swift              # Local favorites persistence
└── README.md                               # This file
```

## Technical Highlights

### Hybrid Architecture
The app uses a modern hybrid approach combining UIKit and SwiftUI:
```swift
class MovieUITableViewCell: UITableViewCell {
    func setup(movieTitle: String, posterURL: String?){
        self.contentConfiguration = UIHostingConfiguration { 
            MovieCellView(movieTitle: movieTitle, posterURL: posterURL) 
        }
    }
}
```

### Modern Async/Await Networking
Network requests use Swift Concurrency for clean, maintainable code:
```swift
func request<T: Decodable>(_ api: API) async throws -> T {
    guard let url = api.buildURL() else {
        throw NetworkError.invalidURL
    }
    
    var request = URLRequest(url: url)
    request.httpMethod = api.method.rawValue
    
    api.headers.forEach { key, value in
        request.setValue(value, forHTTPHeaderField: key)
    }
    
    return try await performRequest(request)
}
```

### Protocol-Oriented Design
ViewModels use protocols for testability and flexibility:
```swift
protocol MainListViewModelProtocol: AnyObject {
    func loadData() async throws -> [Movies]
    func searchMovies(query: String) async throws -> [Movies]
}
```

### AsyncImage with Fallbacks
SwiftUI's AsyncImage provides smooth image loading:
```swift
AsyncImage(url: URL(string: posterURL ?? "")) { phase in
    switch phase {
    case .empty:
        ProgressView()
    case .success(let image):
        image
            .resizable()
            .scaledToFill()
    case .failure, .empty:
        Image(systemName: "film")
            .resizable()
            .scaledToFit()
            .foregroundStyle(.gray)
    @unknown default:
        Image(systemName: "film")
    }
}
```

### Type-Safe API Configuration
Enum-based API configuration ensures type safety:
```swift
enum API {
    case popular(page: Int)
    case search(query: String)
    case movieDetail(id: Int)
    case posterPath(path: String)
    case backdropPath(path: String)
    
    var baseURL: String { ... }
    var endpoint: String { ... }
    var headers: [String: String] { ... }
    
    func buildURL() -> URL? {
        return URL(string: baseURL + endpoint)
    }
}
```

## Architecture Patterns

- **MVVM**: Model-View-ViewModel for separation of concerns
- **Protocol-Oriented Programming**: Testable and flexible component design
- **Async/Await**: Modern Swift concurrency for network operations
- **Dependency Injection**: ViewModels and managers are injected for flexibility
- **UIHostingConfiguration**: Seamless UIKit and SwiftUI integration

## API Integration

The app uses [The Movie Database (TMDB) API](https://www.themoviedb.org/documentation/api) to fetch:
- Popular movies list
- Movie search results
- Detailed movie information
- Movie poster and backdrop images

## Error Handling

Comprehensive error handling for network operations:
```swift
enum NetworkError: Error {
    case invalidURL
    case invalidResponse
    case decodingError
    case serverError(statusCode: Int)
}
```

## Future Enhancements

Potential features to add:
- [ ] Movie trailers and videos
- [ ] Similar movies recommendations
- [ ] Cast and crew information
- [ ] Movie categories/genres filtering
- [ ] Pagination for infinite scrolling
- [ ] Offline mode with cached data
- [ ] Dark mode optimization
- [ ] Share movie details with friends
- [ ] User reviews and ratings
- [ ] watchOS companion app
- [ ] Widgets for favorite movies

## Performance Optimizations

- **Async image loading** prevents UI blocking
- **Cell reuse** with `UITableView` for efficient scrolling
- **Protocol-based architecture** enables easy testing and mocking
- **Lazy loading** of view components
- **SwiftUI hosting** only where beneficial for performance

## Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

## License

This project is available for educational purposes.

## Acknowledgments

- Movie data provided by [The Movie Database (TMDB)](https://www.themoviedb.org/)
- Built with UIKit and SwiftUI
- Designed for iOS by Felipe Alves Amodio

---

**Note**: This app requires an active internet connection to fetch movie data from TMDB API.
