# Purrfect Match

## App Pitch
Purrfect Match is a Tinder-style Flutter app for cat lovers! You can swipe through real cat breeds from TheCatAPI. Swipe right to save a breed to your favorites or swipe left to skip it. You can look at your favorite cat breeds by going to the favorites page and clicking any of your favorite cats to see its photo, origin, lifespan, weight, traits, and description. Favorites are saved on the device and are still there the next time you open the app.

## GIFs
### Swiping a card (gesture)
![Swiping a card (gesture)](docs/screenshots/gesture.gif)
### Clicking no (animation)
![Clicking no (animation)](docs/screenshots/xAnimation.gif)
### Clicking yes (animation)
![Clicking yes (animation)](docs/screenshots/heartAnimation.gif)

## API Used
I used TheCatAPI. It provides me every cats breed name, origin, temperament, lifespan, weight, description, and photo URL. 

## MVVM
![MVVM](docs/screenshots/MVVM.png)

## Build Instructions

### Requirements

- Flutter SDK 3.22 or newer (`flutter --version`)
- A free API key from [thecatapi.com](https://thecatapi.com)
- For iOS: Xcode and an iOS simulator. For web: Google Chrome.

### 1. Clone and install

```bash
git clone https://github.com/amf295/1635-MPX.git
cd 1635-MPX
flutter pub get
```

### 2. Add your API key

The key is not stored in the repository. Copy the example file and put your key in it:

```bash
cp env.example.json env.json
```

Edit `env.json`:

```json
{ "CAT_API_KEY": "your-real-key-here" }
```

`env.json` is listed in `.gitignore`, so it is never committed.

### 3. Run

```bash
# iOS simulator (boot it first: open -a Simulator)
flutter run -d "iPhone 17" --dart-define-from-file=env.json

# Chrome
flutter run -d chrome --dart-define-from-file=env.json
```

### 4. Run the tests

```bash
flutter test
```

## Dependencies

| Package | Purpose |
|---|---|
| `provider` | State management and dependency injection |
| `http` | REST calls to TheCatAPI |
| `shared_preferences` | Saving favorites on the device |
| `flutter_launcher_icons` (dev) | Generating the app icon |
| `flutter_test` (dev) | Unit and widget tests |
