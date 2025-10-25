# RepoReporter - TCA Demo App

A SwiftUI application demonstrating The Composable Architecture (TCA) framework, built as a finished version of the [Kodeco TCA tutorial](https://www.kodeco.com/24550178-getting-started-with-the-composable-architecture).

<div align="center">
  <img src="screenshot1.png" alt="App Screenshot 1" width="210">
  <img src="screenshot2.png" alt="App Screenshot 2" width="210">
  
</div>

## 🏗️ Architecture Overview

This project showcases The Composable Architecture (TCA) framework, which provides a structured approach to building SwiftUI applications with:

- **Unidirectional data flow**
- **Predictable state management**
- **Composable features**
- **Easy testing**
- **Clear separation of concerns**

## 🎯 Features

### Repository Tab
- Displays the latest public GitHub repositories from Kodeco
- Shows repository details including:
  - Name and description
  - Star count and fork count
  - Programming language
- Favorite/unfavorite repositories functionality
- Real-time data fetching from GitHub API

### User Tab
- Displays GitHub user information for Kodeco
- Shows user profile details including:
  - Name and bio
  - Public repository count
  - Follower count

### Favorites Tab
- Lists all favorited repositories
- Persistent favorite state management
- Easy access to saved repositories

## 🏛️ TCA Components

The app demonstrates the five core TCA components:

### 1. State
```swift
struct RepositoryState: Equatable {
    var repositories: [RepositoryModel] = []
    var favoriteRepositories: [RepositoryModel] = []
}
```

### 2. Actions
```swift
enum RepositoryAction: Equatable {
    case onAppear
    case dataLoaded(Result<[RepositoryModel], APIError>)
    case favoriteButtonTapped(RepositoryModel)
}
```

### 3. Environment
```swift
struct RepositoryEnvironment {
    var repositoryRequest: (JSONDecoder) -> Effect<[RepositoryModel], APIError>
}
```

### 4. Reducer
The reducer handles state transformations based on actions:
- Fetches data when the view appears
- Updates state with loaded data
- Manages favorite repository toggling

### 5. Store
The store connects the UI to the state management system, providing a single source of truth.

## 🧩 Feature Composition

The app demonstrates TCA's composition capabilities:

- **Root Feature**: Combines User and Repository features
- **User Feature**: Manages user profile data
- **Repository Feature**: Handles repository listing and favorites

Each feature can be developed, tested, and run in isolation while being composed together seamlessly.

## 🔧 Technical Implementation

### Dependencies
- **SwiftUI**: Modern declarative UI framework
- **Combine**: Reactive programming framework
- **The Composable Architecture**: State management framework
- **URLSession**: Network requests to GitHub API

### API Integration
- Fetches data from GitHub's public API
- Handles network errors gracefully
- Includes dummy data effects for testing

### Error Handling
```swift
enum APIError: Error {
    case downloadError
    case decodingError
}
```

## 🧪 Testing

The project includes comprehensive test coverage demonstrating TCA's testing capabilities:

- **TestStore**: For reducer testing without effects
- **Effect testing**: For testing side effects like API calls
- **State validation**: Ensuring state changes work as expected

## 🚀 Getting Started

### Prerequisites
- Xcode 13.0+
- iOS 15.0+
- Swift 5.5+

### Installation
1. Clone the repository
2. Open `RepoReporter.xcodeproj` in Xcode
3. Build and run the project

### Dependencies
The project uses Swift Package Manager to include The Composable Architecture framework.

## 📚 Learning Resources

This project is based on the comprehensive tutorial:
- [Getting Started With The Composable Architecture](https://www.kodeco.com/24550178-getting-started-with-the-composable-architecture)

### Key TCA Concepts Demonstrated
- **State Management**: Centralized state with predictable updates
- **Action Handling**: Clear event handling with type safety
- **Effect Management**: Side effect handling with dependency injection
- **Feature Composition**: Building complex apps from simple features
- **Testing**: Comprehensive testing strategies for all components

## 🎨 UI/UX Features

- **Modern SwiftUI Design**: Clean, intuitive interface
- **Tab-based Navigation**: Easy switching between features
- **Real-time Updates**: Live data from GitHub API
- **Favorites Management**: Persistent favorite state
- **Error Handling**: Graceful error states and loading indicators

## 🔄 Data Flow

1. **User Interaction** → Action dispatched to Store
2. **Store** → Reducer processes action
3. **Reducer** → Updates state and returns effects
4. **Effects** → Handle side effects (API calls, etc.)
5. **State Change** → UI automatically updates

## 🏆 Benefits of TCA

- **Predictable**: Clear data flow makes debugging easier
- **Testable**: Each component can be tested in isolation
- **Composable**: Features can be built independently and combined
- **Maintainable**: Clear separation of concerns
- **Scalable**: Architecture scales well with app complexity

## 📝 License

This project is for educational purposes, demonstrating TCA concepts and best practices.

## 🤝 Contributing

This is a learning project based on the Kodeco tutorial. Feel free to explore the code and experiment with TCA concepts!

---

*Built with ❤️ using The Composable Architecture*
