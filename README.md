# mpx_cat

## App Pitch
Purrfect Match is a Tinder-style Flutter app for cat lovers! You can swipe through real cat breeds from TheCatAPI. Swipe right to save a breed to your favorites or swipe left to skip it. You can look at your favorite cat breeds by going to the favorites page and clicking any of your favorite cats to see its photo, origin, lifespan, weight, traits, and description. Favorites are saved on the device and are still there the next time you open the app.

## GIFs
![Swiping a card (gesture)](docs/screenshots/gesture.gif)
![Clicking no (animation)](docs/screenshots/xAnimation.gif)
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

In VS Code you can pick a device in the bottom-right corner and press **F5**. `.vscode/launch.json` passes the key automatically.

> Running without `--dart-define-from-file=env.json` sends no key, so the app shows its error state. That is also an easy way to see the error screen.

> On Chrome, the CORS rules for the cat photos are handled with `webHtmlElementStrategy: WebHtmlElementStrategy.prefer`. The black-and-white swipe effect is a gray overlay on web and a true grayscale filter on iOS and Android.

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
