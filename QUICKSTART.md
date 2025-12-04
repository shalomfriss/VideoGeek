# Quick Start Guide

Get the Video Bookmark Aggregator app running in 5 minutes!

## Prerequisites Check

```bash
# Check Flutter installation
flutter --version

# Check available devices
flutter devices
```

You should see Flutter 3.9.2+ and at least one device available.

## Installation Steps

### 1. Navigate to Project
```bash
cd video_bookmark_aggregator
```

### 2. Get Dependencies
```bash
flutter pub get
```

This will download all required packages (Provider, SharedPreferences, URL Launcher, etc.)

### 3. Run the App

#### For iOS Simulator
```bash
flutter run -d "iPhone 16 Plus"
```

#### For Android Emulator
```bash
flutter run -d emulator-5554
```

#### For Chrome (Web)
```bash
flutter run -d chrome
```

#### For macOS Desktop
```bash
flutter run -d macos
```

#### Let Flutter Choose
```bash
flutter run
```
Flutter will show you available devices and let you choose.

## First Launch Experience

### What You'll See

1. **App Bar** with:
   - "Video Bookmarks" title
   - View mode toggle (Categories/Platforms)
   - Refresh button
   - Account menu icon

2. **Main Content**:
   - Mock data with 8 sample videos already loaded
   - Videos from all 4 platforms
   - Multiple categories (Cooking, Travel, Entertainment, etc.)

### Try These Features

#### 1. Switch View Modes
- Click the **Categories** button to see videos grouped by category
- Click the **Platforms** button to see videos grouped by platform
- Notice how the same videos appear differently organized

#### 2. Explore Categories (in Category View)
- Tap any category to expand/collapse
- Notice platform icons on each video card
- See videos that appear in multiple categories

#### 3. Explore Platforms (in Platform View)
- Tap any platform to expand/collapse
- See category chips showing distribution
- Notice consolidated category counts

#### 4. Open a Video
- Tap any video card
- It will open in your browser or external app

#### 5. View Connection Status
- Click the **account icon** (top right)
- See all 4 platforms listed
- Gray indicators show "not connected" (mock data doesn't require auth)

#### 6. Test Authentication Flow
- Click on any platform in the account menu
- See the login dialog with instructions
- Enter any text as a "mock token"
- Click **Connect**
- See success message
- Platform now shows green checkmark

#### 7. Test Sync
- Click the **refresh button**
- See loading indicator briefly
- Mock data refreshes (in real app, would fetch from APIs)

## Running Tests

### Analyze Code
```bash
flutter analyze
```
Should show: "No issues found!"

### Run Tests (when added)
```bash
flutter test
```

## Building for Production

### iOS
```bash
flutter build ios
```

### Android
```bash
flutter build apk
# or for app bundle
flutter build appbundle
```

### Web
```bash
flutter build web
```

### macOS
```bash
flutter build macos
```

## Troubleshooting

### Issue: "flutter: command not found"
**Solution**: Install Flutter SDK from https://flutter.dev

### Issue: "No devices found"
**Solution**:
- For iOS: Open Simulator app or connect iPhone
- For Android: Start emulator via Android Studio
- For Web: Chrome should be auto-detected
- For macOS: Should always be available on Mac

### Issue: "Pub get failed"
**Solution**:
```bash
flutter clean
flutter pub get
```

### Issue: App won't build
**Solution**:
```bash
flutter doctor
```
Fix any issues shown by Flutter Doctor

### Issue: "SDK version conflict"
**Solution**: Check pubspec.yaml has correct SDK constraints
```yaml
environment:
  sdk: ^3.9.2
```

## Next Steps

### Explore the Code
- `lib/main.dart` - Entry point
- `lib/screens/home_screen.dart` - Main UI
- `lib/providers/app_state.dart` - State management
- `lib/services/` - Data services

### Customize
- Change color scheme in `lib/main.dart`
- Add more mock data in `lib/services/video_service.dart`
- Modify UI layouts in `lib/screens/`

### Integrate Real APIs
See README.md for API integration instructions for:
- YouTube Data API v3
- Instagram Basic Display API
- TikTok Developer API
- Facebook Graph API

## Development Tips

### Hot Reload
After making code changes:
- Press `r` in terminal
- Or save file (if using IDE with auto-reload)
- Changes appear instantly!

### Hot Restart
For larger changes:
- Press `R` in terminal
- App restarts with changes

### Debug Mode
```bash
flutter run --debug
```

### Profile Mode (test performance)
```bash
flutter run --profile
```

### Release Mode (test final app)
```bash
flutter run --release
```

### View Logs
```bash
flutter logs
```

## IDE Setup

### VS Code
1. Install Flutter extension
2. Open project folder
3. Press F5 to run with debugger

### Android Studio
1. Install Flutter plugin
2. Import project
3. Click Run button

### Xcode (for iOS)
1. Open ios/Runner.xcworkspace
2. Select simulator
3. Click Run

## Common Commands Cheat Sheet

| Command | Description |
|---------|-------------|
| `flutter run` | Run app |
| `flutter devices` | List devices |
| `flutter doctor` | Check setup |
| `flutter clean` | Clean build files |
| `flutter pub get` | Get dependencies |
| `flutter pub upgrade` | Upgrade dependencies |
| `flutter analyze` | Check for issues |
| `flutter test` | Run tests |
| `flutter build <platform>` | Build for platform |

## Need Help?

- Check `README.md` for detailed documentation
- Check `ARCHITECTURE.md` for code structure
- Check `FEATURES.md` for feature documentation
- Run `flutter doctor` to diagnose issues
- Visit https://flutter.dev for Flutter docs

## Enjoy!

You're all set! The app is now running with sample data. Start exploring the features and customize it to your needs! 🎉
