# WeatherMap – iOS MVVM Sample App

WeatherMap is a simple iOS app that lets users:

- Enter the **name of a city**
- Fetch its **current weather** from the **OpenWeatherMap API**
- View a **summary on the home screen**
- See **full details on a separate screen**
- Save a **favourite city**, which auto-populates the home screen on launch

The project is built to demonstrate:

- **MVVM architecture**
- **UIKit + Storyboards**
- **SOLID principles**
- **Dependency Injection**
- **Unit Testing**
- **View lifecycle** across multiple screens

---

## Features

1. **Splash Screen**
   - Initial screen that briefly appears, then navigates to Home.
   - Uses `SplashViewModel` with a simple timer to simulate startup work.

2. **Home Screen**
   - Input field to enter a **city name**
   - Button to **fetch weather**
   - Shows **weather description + temperature**
   - Button to **save favourite city** (persisted using `UserDefaults`)
   - Button to **view details** on a separate screen
   - Shows a **loading indicator** while fetching data

3. **Detail Screen**
   - Displays description with:
     - City name  
     - Full weather description  
     - Temperature (in °C)

---

## Project Structure

### Architecture

- **Models**
  - `WeatherResponse`: `Codable` model matching OpenWeatherMap JSON.

- **Services**
  - `WeatherService` (protocol)
  - `OpenWeatherService` (implementation using `URLSession`)
  - `FavoriteCityStore` (protocol)
  - `UserDefaultsFavoriteCityStore` (UserDefaults-based implementation)

- **ViewModels**
  - `SplashViewModel`
  - `HomeViewModel`
  - `DetailViewModel`

- **Views / ViewControllers**
  - `SplashViewController`
  - `HomeViewController`
  - `DetailViewController`
  - All wired via **Main.storyboard**:
    - Splash (initial VC) → Home (show segue: `showHome`)
    - Home → Detail (show segue: `showDetail`)

- **Tests**
  - `WeatherServiceMock`
  - `FavoriteCityStoreMock`
  - `HomeViewModelTests` (tests success, error, and favourite saving cases)

### MVVM & SOLID

- ViewModels depend on **abstractions** (`WeatherService`, `FavoriteCityStore`).
- Concrete implementations are injected (Dependency Injection).
- ViewControllers handle only **UI & navigation**, not business logic.
- ViewModels can be unit tested independently of UIKit.

---

## Requirements

- **iOS**: 13.0+
- **Language**: Swift
- **UI**: UIKit + Storyboards
- **Tools**: Xcode (latest stable version recommended)
- **Network**: Internet connection (for API calls)

---

## Getting Started

### 1. Clone the Repository

```bash
git clone <repo-url>
cd WeatherMap
```

### 2. Open the .xcodeproj (or .xcworkspace if you use one) in Xcode:

open WeatherCity.xcodeproj

### 3. Get an OpenWeatherMap API Key

Go to https://openweathermap.org/

Create an account (free tier is fine).

Create an API key under API keys.

Copy your API key.

## API Key Setup (IMPORTANT) ✅

The app expects the OpenWeather API key to be provided via a small helper file.

In the project replace "<YOUR_API_KEY>" in `APIKeys` file with your actual OpenWeatherMap API key.

On running, the user must add the API key in
APIKeys.openWeatherMapAPIKey

In HomeViewController, the OpenWeatherService is initialized like this:

```swift
private lazy var viewModel: HomeViewModel = {
    let weatherService = OpenWeatherService(apiKey: APIKeys.openWeatherMapAPIKey)
    let favoriteStore = UserDefaultsFavoriteCityStore()
    return HomeViewModel(weatherService: weatherService,
                         favoriteStore: favoriteStore)
}()
```

If openWeatherMapAPIKey is empty or invalid, API calls will fail and you’ll see an error alert in the app.

## Running the App

1. Select a simulator or a real device in Xcode.

2. Press Run (⌘ + R).

3. Flow:

  - Splash screen appears.
  
  - App navigates to Home Screen.
  
  - Enter a city (e.g., "London"), tap Get Weather.
  
  - Wait for the loader to finish → summary appears.
  
  - Tap Save as Favourite to store the city.
  
  - Tap See Details to navigate to the detail screen.

Next launch, your favourite city will prepopulate the text field.

## Running Unit Tests

In Xcode menu, go to Product → Test (or press ⌘ + U).

Ensure the test target is selected.

Tests include:

  - Successful weather loading

  - Handling empty city input

  - Saving favourite city via FavoriteCityStore

## Notes & Possible Extensions

- Improve error messaging by reading HTTP status codes.

- Add offline caching of last known weather.

- Add localisation for multiple languages.

- Style the UI with custom fonts, colors, and icons.

## License

This project is for educational/demo purposes.
Feel free to modify and extend it as needed.
