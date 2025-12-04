# Video Bookmark Aggregator

A Flutter application that aggregates video bookmarks from Facebook, Instagram, TikTok, and YouTube. The app allows you to view your bookmarks organized by category or by platform, with intelligent duplicate consolidation.

## Features

- **Multi-Platform Support**: Connect to Facebook, Instagram, TikTok, and YouTube
- **Dual View Modes**:
  - **By Category**: View all videos grouped by categories (e.g., Cooking, Travel, Entertainment) with platform icons showing where each video was bookmarked
  - **By Platform**: View videos organized by platform, showing category distribution within each platform
- **Duplicate Consolidation**: Videos appearing in multiple categories are shown without duplication
- **Easy Authentication**: Simple login dialogs for each platform with step-by-step instructions
- **Sync Functionality**: Refresh bookmarks from all connected platforms
- **Platform Status**: Visual indicators showing which platforms are connected

## Getting Started

### Prerequisites

- Flutter SDK (3.9.2 or higher)
- Dart SDK (3.9.2 or higher)
- iOS Simulator, Android Emulator, or physical device

### Installation

1. Navigate to the project directory:
```bash
cd video_bookmark_aggregator
```

2. Install dependencies:
```bash
flutter pub get
```

3. Run the app:
```bash
flutter run
```

## Usage

### Connecting Platforms

1. Click on the **account icon** in the top-right corner
2. Select the platform you want to connect
3. Follow the instructions in the login dialog to obtain an access token
4. Paste the access token and click **Connect**

### Viewing Bookmarks

**By Category View**:
- Switch to "Categories" mode using the segmented button in the app bar
- Videos are grouped by their categories
- Each video shows a platform icon indicating where it was bookmarked
- Categories with duplicate videos show each video only once

**By Platform View**:
- Switch to "Platforms" mode using the segmented button
- Videos are grouped by their source platform
- Each platform section shows category chips with video counts
- Categories appearing in multiple videos are consolidated

### Syncing Bookmarks

- Click the **refresh icon** in the app bar to sync bookmarks from all connected platforms
- The app will fetch the latest bookmarks and update the display

### Managing Connections

- Click the **account icon** to see connection status
- Green checkmark indicates a connected platform
- Click on a connected platform to disconnect

## API Integration

This app includes placeholder authentication and mock data for demonstration. To integrate with real APIs:

### YouTube

1. Go to [Google Cloud Console](https://console.cloud.google.com/)
2. Create a project and enable YouTube Data API v3
3. Create OAuth 2.0 credentials
4. Update `lib/services/video_service.dart` with actual API calls

### Instagram

1. Go to [Facebook Developer Portal](https://developers.facebook.com/)
2. Create an app with Instagram Basic Display API
3. Implement Instagram Graph API calls in `lib/services/video_service.dart`

### TikTok

1. Go to [TikTok Developer Portal](https://developers.tiktok.com/)
2. Register your app and get API credentials
3. Implement TikTok API integration in `lib/services/video_service.dart`

### Facebook

1. Go to [Facebook Developer Portal](https://developers.facebook.com/)
2. Create an app and enable Graph API
3. Update video fetching logic in `lib/services/video_service.dart`

## Project Structure

```
lib/
├── main.dart                 # App entry point
├── models/
│   ├── video_bookmark.dart   # Video bookmark data model
│   └── platform_auth.dart    # Platform authentication model
├── services/
│   ├── auth_service.dart     # Authentication service
│   └── video_service.dart    # Video fetching and management
├── providers/
│   └── app_state.dart        # Global app state management
├── screens/
│   ├── home_screen.dart      # Main screen
│   ├── category_view.dart    # Category-based view
│   └── platform_view.dart    # Platform-based view
└── widgets/
    ├── platform_icon.dart    # Platform icon widget
    ├── video_card.dart       # Video card widget
    └── login_dialog.dart     # Authentication dialog
```

## Technologies Used

- **Flutter**: UI framework
- **Provider**: State management
- **shared_preferences**: Local data persistence
- **http**: HTTP requests (for API integration)
- **url_launcher**: Opening video links
- **webview_flutter**: Web authentication flows

## Future Enhancements

- Real API integration with OAuth 2.0
- Video playback within the app
- Search and filter functionality
- Custom category creation
- Export bookmarks
- Sharing functionality
- Dark mode support

## License

This project is created for demonstration purposes.
