# DemoApp

DemoApp is an iOS application built with SwiftUI and a multi-module architecture.

## Run the project
1. Open `DemoApp.xcodeproj`.
2. Select an iOS Simulator, for example `iPhone 16`.
3. Build and run the app.

## Architecture

### Multi-module structure
- `DemoApp`: the application target, root composition, and navigation entry point.
- `Authorization`: authentication flow, login UI, view models, and Firebase-backed auth logic.
- `Onboarding`: splash and onboarding screens.
- `UI`: shared UI components, reusable assets, and background provider abstractions.

### MVVM + Router
- Each feature module follows `MVVM`.
- Views are responsible for rendering and user interaction.
- View models hold presentation state and user actions.
- Navigation is coordinated by `AppRouter` from the core application layer.

### Dependency injection
- Dependencies are created in the app layer and injected into feature modules.
- View models receive their dependencies through dedicated dependency structs.
- Shared services such as the background provider are injected into views instead of being hardcoded.

### Observation
- The app uses Apple's `Observation` framework.
- Feature view models are declared with `@Observable`.
- SwiftUI views bind directly to observable state for simple and explicit UI updates.

### Firebase
- Firebase is used for authentication.
- The authorization flow is backed by `FirebaseAuth`.
- Firebase is configured at application startup in the app target.

## Authentication flow
- The login form validates empty email and password fields locally.
- Authentication errors are mapped into user-friendly messages in the feature module.
- Successful authentication returns a lightweight authenticated user model to the app layer.

## Test accounts

- Account 1: `email = s1v2qbv8qo@lnovic.com`, `password = TestUser1`
- Account 2: `email = b7fojb5jou@ozsaip.com`, `password = TestUser2`
- Account 3: `email = 429y7d6z5s@lnovic.com`, `password = TestUser3`

