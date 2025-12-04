# Architecture Documentation

## Overview

This Flutter app follows a clean architecture pattern with clear separation of concerns:

```
┌─────────────────────────────────────────────────────┐
│                   Presentation Layer                 │
│  (Screens & Widgets - UI Components)                │
├─────────────────────────────────────────────────────┤
│                   Business Logic Layer               │
│  (Providers - State Management)                     │
├─────────────────────────────────────────────────────┤
│                   Data Layer                         │
│  (Services - Data Fetching & Storage)               │
├─────────────────────────────────────────────────────┤
│                   Models                             │
│  (Data Structures)                                  │
└─────────────────────────────────────────────────────┘
```

## Layer Details

### 1. Models Layer
**Location**: `lib/models/`

**Purpose**: Define data structures used throughout the app.

- `video_bookmark.dart`: Represents a video bookmark with metadata
- `platform_auth.dart`: Represents authentication state for each platform

**Key Features**:
- Serialization/deserialization (toJson/fromJson)
- Enum for Platform types (Facebook, Instagram, TikTok, YouTube)

### 2. Services Layer
**Location**: `lib/services/`

**Purpose**: Handle data operations and external API interactions.

- `auth_service.dart`: Manages platform authentication
  - Save/retrieve authentication tokens
  - Handle login/logout operations
  - Uses SharedPreferences for persistence

- `video_service.dart`: Manages video bookmarks
  - Fetch bookmarks from platforms
  - Group bookmarks by category or platform
  - Consolidate duplicate entries
  - Currently uses mock data (ready for real API integration)

### 3. Providers Layer (Business Logic)
**Location**: `lib/providers/`

**Purpose**: Manage application state and business logic.

- `app_state.dart`: Central state management using Provider pattern
  - Holds all bookmarks and authentication states
  - Manages view mode (by category or by platform)
  - Coordinates between UI and services
  - Provides computed properties for grouped data

**State Management Flow**:
```
User Action → Widget → AppState → Service → Data
                ↓                     ↓
              Notify              Update State
                ↓                     ↓
            UI Updates ← Listeners ← notifyListeners()
```

### 4. Presentation Layer

#### Screens
**Location**: `lib/screens/`

Main application screens:

- `home_screen.dart`: Main container screen
  - App bar with view mode toggle
  - Platform connection menu
  - Sync functionality
  - Delegates to CategoryView or PlatformView

- `category_view.dart`: Display bookmarks grouped by category
  - Expandable sections per category
  - Grid layout of video cards
  - Shows platform icons on each video

- `platform_view.dart`: Display bookmarks grouped by platform
  - Expandable sections per platform
  - Category chips showing distribution
  - Grid layout of video cards

#### Widgets
**Location**: `lib/widgets/`

Reusable UI components:

- `platform_icon.dart`: Circular icon for each platform
  - Platform-specific colors
  - Platform-specific icons

- `video_card.dart`: Card displaying video information
  - Thumbnail image
  - Title and categories
  - Optional platform icon
  - Click to open video URL

- `login_dialog.dart`: Authentication dialog
  - Platform-specific instructions
  - Access token input
  - Form validation

## Data Flow Examples

### Authentication Flow
```
1. User clicks account icon → Platform selection
2. LoginDialog shown → User enters access token
3. AppState.authenticate() called
4. AuthService saves credentials to SharedPreferences
5. AppState.syncPlatform() fetches bookmarks
6. VideoService.fetchBookmarksFromPlatform() called
7. New bookmarks added to state
8. UI updates automatically via Provider
```

### View Mode Toggle Flow
```
1. User clicks Categories/Platforms button
2. AppState.setViewMode() called
3. notifyListeners() triggered
4. Consumer widgets rebuild
5. HomeScreen shows appropriate view
6. Data is regrouped by AppState computed properties
```

### Bookmark Display Flow
```
CategoryView:
AppState.bookmarksByCategory 
  → VideoService.groupByCategory()
  → Map<String, List<VideoBookmark>>
  → ExpansionTile per category
  → GridView of VideoCards

PlatformView:
AppState.bookmarksByPlatform
  → VideoService.groupByPlatform()
  → Map<Platform, List<VideoBookmark>>
  → ExpansionTile per platform
  → Category chips + GridView of VideoCards
```

## Key Design Decisions

### 1. State Management: Provider
- Simple and efficient
- Good for small to medium apps
- Easy to understand and maintain
- Built-in to Flutter ecosystem

### 2. Data Persistence: SharedPreferences
- Lightweight key-value storage
- Perfect for auth tokens and cached bookmarks
- Platform-agnostic
- Simple API

### 3. Duplicate Consolidation
- Implemented in VideoService
- Videos with same ID are treated as duplicates
- Categories can contain same video without duplication
- Efficient using Set operations

### 4. Mock Data
- Included for demonstration
- Easy to replace with real API calls
- Same interface for mock and real data
- Located in VideoService._getMockBookmarks()

## Extending the App

### Adding a New Platform

1. Add to Platform enum in `video_bookmark.dart`:
```dart
enum Platform { facebook, instagram, tiktok, youtube, newPlatform }
```

2. Add color/icon in `platform_icon.dart`:
```dart
case Platform.newPlatform:
  return const Color(0xFF123456);
```

3. Add authentication logic in `auth_service.dart`
4. Add API integration in `video_service.dart`
5. Add instructions in `login_dialog.dart`

### Implementing Real API Integration

Replace `VideoService.fetchBookmarksFromPlatform()`:

```dart
Future<List<VideoBookmark>> fetchBookmarksFromPlatform(
  Platform platform, 
  String? accessToken
) async {
  switch (platform) {
    case Platform.youtube:
      return await _fetchYouTubeBookmarks(accessToken);
    case Platform.instagram:
      return await _fetchInstagramBookmarks(accessToken);
    // ... etc
  }
}
```

### Adding Search Functionality

1. Add search state to AppState
2. Create filter method in VideoService
3. Add SearchBar widget to HomeScreen
4. Filter bookmarks before display

## Testing Strategy

### Unit Tests
- Test data models (serialization/deserialization)
- Test service methods (grouping, filtering)
- Test state management logic

### Widget Tests
- Test individual widgets render correctly
- Test user interactions
- Test state changes

### Integration Tests
- Test complete user flows
- Test authentication process
- Test data syncing

## Performance Considerations

- **Lazy Loading**: ExpansionTiles load content only when expanded
- **Image Caching**: Network images are automatically cached by Flutter
- **State Updates**: Only affected widgets rebuild via Consumer
- **Data Grouping**: Computed once and cached until data changes

## Security Notes

- Access tokens stored in SharedPreferences (consider encryption for production)
- No tokens sent to any server (all processing local)
- Platform-specific security should follow OAuth 2.0 best practices
- Consider using flutter_secure_storage for sensitive data
