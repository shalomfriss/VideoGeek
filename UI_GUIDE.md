# UI Guide - Video Bookmark Aggregator

This guide describes what you'll see when running the app.

## 🎨 Color Scheme

### Platform Colors
- **YouTube**: Red (#FF0000) with play circle icon
- **Instagram**: Pink (#E4405F) with camera icon  
- **TikTok**: Black (#000000) with music note icon
- **Facebook**: Blue (#1877F2) with Facebook icon

### Theme
- Primary Color: Deep Purple
- Material Design 3 (Material You)
- Light mode (dark mode not implemented yet)

## 📱 Screen-by-Screen Walkthrough

### Home Screen - Category View

```
┌─────────────────────────────────────────────┐
│ Video Bookmarks                             │
│ [Categories|Platforms] 🔄 👤               │
├─────────────────────────────────────────────┤
│                                             │
│ ▼ Cooking (2 videos)                       │
│   ┌───────────┐  ┌───────────┐            │
│   │ [Thumb]   │  │ [Thumb]   │            │
│   │ 🔴        │  │ 🔴        │            │
│   │ Amazing   │  │ Cooking   │            │
│   │ Cooking   │  │ Show -    │            │
│   │ Tutorial  │  │ Italian   │            │
│   │ #Cooking  │  │ #Cooking  │            │
│   │ #Tutorial │  │ #Tutorial │            │
│   └───────────┘  └───────────┘            │
│                                             │
│ ▼ Entertainment (3 videos)                 │
│   ┌───────────┐  ┌───────────┐  ┌────────┐│
│   │ [Thumb]   │  │ [Thumb]   │  │[Thumb] ││
│   │ 📷        │  │ 🎵        │  │ 🎵     ││
│   │ Funny Cat │  │ Dance     │  │Comedy  ││
│   │ Video     │  │ Challenge │  │Sketch  ││
│   │ #Pets     │  │ #Dance    │  │#Comedy ││
│   │ #Enterta..│  │ #Enterta..│  │#Enter..││
│   └───────────┘  └───────────┘  └────────┘│
│                                             │
│ ▶ Fitness (1 video)                        │
│ ▶ Travel (3 videos)                        │
└─────────────────────────────────────────────┘
```

**Elements:**
- Expandable category sections (tap to collapse/expand)
- Video count per category
- Platform icons on each video (top-right corner)
- Category chips below each video
- Grid layout (2-3 columns depending on screen width)

### Home Screen - Platform View

```
┌─────────────────────────────────────────────┐
│ Video Bookmarks                             │
│ [Categories|Platforms] 🔄 👤               │
├─────────────────────────────────────────────┤
│                                             │
│ 🔴 ▼ YouTube (2 videos)                    │
│ Categories: [Cooking (2)] [Tutorial (1)]   │
│ ────────────────────────────────────────    │
│   ┌───────────┐  ┌───────────┐            │
│   │ [Thumb]   │  │ [Thumb]   │            │
│   │ Amazing   │  │ Cooking   │            │
│   │ Cooking   │  │ Show -    │            │
│   │ Tutorial  │  │ Italian   │            │
│   │ #Cooking  │  │ #Cooking  │            │
│   │ #Tutorial │  │ #Tutorial │            │
│   └───────────┘  └───────────┘            │
│                                             │
│ 📷 ▼ Instagram (2 videos)                  │
│ Categories: [Pets (1)] [Fitness (1)]       │
│ ────────────────────────────────────────    │
│   ┌───────────┐  ┌───────────┐            │
│   │ [Thumb]   │  │ [Thumb]   │            │
│   │ Funny Cat │  │ Workout   │            │
│   │ Video     │  │ Routine   │            │
│   └───────────┘  └───────────┘            │
│                                             │
│ 🎵 ▶ TikTok (2 videos)                     │
│ 🔵 ▶ Facebook (2 videos)                   │
└─────────────────────────────────────────────┘
```

**Elements:**
- Platform icon and name
- Video count per platform
- Category chips showing distribution
- Videos displayed without redundant platform icon
- Expandable platform sections

### Account Menu (Popup)

```
┌─────────────────────────────┐
│ 🔴 YouTube           ⚪      │
│ 📷 Instagram         ⚪      │
│ 🎵 TikTok            ⚪      │
│ 🔵 Facebook          ⚪      │
└─────────────────────────────┘
```

**Not Connected State:**
- Gray circle indicator (⚪)
- Tap to show login dialog

**Connected State:**
```
┌─────────────────────────────┐
│ 🔴 YouTube           ✅      │
│ 📷 Instagram         ⚪      │
│ 🎵 TikTok            ⚪      │
│ 🔵 Facebook          ✅      │
└─────────────────────────────┘
```
- Green checkmark (✅)
- Tap to show logout confirmation

### Login Dialog

```
┌───────────────────────────────────────┐
│ 🔴 Connect YouTube           ✕       │
├───────────────────────────────────────┤
│ To access your bookmarks from         │
│ YouTube, you need to authenticate.    │
│                                       │
│ ┌─────────────────────────────────┐  │
│ │ How to get your access token:   │  │
│ │                                 │  │
│ │ 1. Go to Google Cloud Console   │  │
│ │ 2. Create a project and enable  │  │
│ │    YouTube Data API v3          │  │
│ │ 3. Create OAuth 2.0 credentials │  │
│ │ 4. Copy the access token        │  │
│ └─────────────────────────────────┘  │
│                                       │
│ Access Token                          │
│ ┌─────────────────────────────────┐  │
│ │ Paste your access token here    │  │
│ │                                 │  │
│ │                                 │  │
│ └─────────────────────────────────┘  │
│                                       │
│           [Cancel]  [Connect]         │
└───────────────────────────────────────┘
```

**Elements:**
- Platform icon and name
- Clear instructions
- Multi-line text input
- Cancel and Connect buttons
- Loading state when connecting

### Empty State

```
┌─────────────────────────────────────────┐
│ Video Bookmarks                         │
│ [Categories|Platforms] 🔄 👤           │
├─────────────────────────────────────────┤
│                                         │
│              📹                         │
│         (large gray icon)               │
│                                         │
│       No bookmarks yet                  │
│                                         │
│   Connect your accounts to sync         │
│          bookmarks                      │
│                                         │
│      [➕ Connect Account]               │
│                                         │
└─────────────────────────────────────────┘
```

**Elements:**
- Large video library icon
- Friendly message
- Call-to-action button
- Tapping button shows platform selector

### Video Card (Detailed View)

```
┌─────────────────────────┐
│ ┌─────────────────────┐ │
│ │   [Thumbnail]       │ │
│ │    16:9 aspect      │ │
│ │                  🔴 │ │ ← Platform icon
│ └─────────────────────┘ │
│                         │
│ Amazing Cooking         │
│ Tutorial                │ ← Title (max 2 lines)
│                         │
│ [Cooking] [Tutorial]    │ ← Category chips
└─────────────────────────┘
```

**Card Features:**
- Rounded corners (12px radius)
- Elevation shadow
- Platform icon badge (optional)
- Placeholder for missing images
- Tap to open video link

### Feedback Messages

**Success:**
```
┌────────────────────────────────┐
│ ✓ Connected to YouTube         │ (Green background)
└────────────────────────────────┘
```

**Info:**
```
┌────────────────────────────────┐
│ ↻ Syncing bookmarks...         │ (Gray background)
└────────────────────────────────┘
```

**Error:**
```
┌────────────────────────────────┐
│ ✗ Connection failed            │ (Red background)
└────────────────────────────────┘
```

## 🎭 Interactive Elements

### Buttons
- **Segmented Button**: Category/Platform toggle
  - Selected: Filled background
  - Unselected: Outlined style

- **Icon Buttons**: Refresh, Account
  - Circular ripple effect
  - Standard Material Design size

- **Elevated Buttons**: Connect, Disconnect
  - Primary color background
  - White text
  - Rounded corners

- **Text Buttons**: Cancel
  - No background
  - Primary color text

### Cards
- **Hover**: Slight elevation increase (web/desktop)
- **Tap**: Ripple effect
- **Active**: Slight scale down

### Expansion Tiles
- **Collapsed**: Arrow pointing right (▶)
- **Expanded**: Arrow pointing down (▼)
- **Animation**: Smooth expand/collapse

### Loading States
- **Circular Progress**: Centered, primary color
- **Button Loading**: Small spinner replacing text
- **Backdrop**: Dim overlay when syncing

## 📐 Layout Specifications

### Grid
- **Max Card Width**: 400px
- **Aspect Ratio**: 0.85 (slightly taller than wide)
- **Spacing**: 8px between cards
- **Padding**: 8px around grid

### Typography
- **Title**: 20px, semibold
- **Subtitle**: 14px, regular
- **Body**: 16px, regular
- **Chip**: 11px, medium
- **Button**: 14px, medium

### Spacing
- **Section Padding**: 8-16px
- **Card Padding**: 12px
- **Chip Spacing**: 4-8px
- **Icon Size**: 24px (small), 32px (medium), 40px (large)

## 🎬 Animations

### Page Transitions
- Smooth fade and scale
- Duration: 300ms
- Curve: easeInOut

### List Animations
- Staggered appearance
- Each item delays 50ms

### Loading
- Circular progress rotates
- Infinite animation

### Expansion
- Smooth height transition
- Duration: 200ms

## 💡 UX Patterns

### Information Hierarchy
1. Platform/Category name (most prominent)
2. Video count
3. Video thumbnails
4. Video titles
5. Category chips

### Color Usage
- **Primary Actions**: Purple (theme color)
- **Status Good**: Green
- **Status Warning**: Orange
- **Status Error**: Red
- **Neutral**: Gray
- **Platform Specific**: Brand colors

### Touch Targets
- Minimum 48x48 dp (Material Design guideline)
- Cards are fully tappable
- Adequate spacing between interactive elements

### Feedback
- Visual: Color changes, animations
- Tactile: Haptic feedback (on supported devices)
- Auditory: None (respects user preferences)

## 🖼️ Sample Data Overview

The app comes pre-loaded with 8 videos:

| Platform | Videos | Categories |
|----------|--------|------------|
| YouTube | 2 | Cooking, Tutorial |
| Instagram | 2 | Pets, Fitness, Entertainment, Tutorial |
| TikTok | 2 | Entertainment, Dance, Comedy |
| Facebook | 2 | Travel, Vlog, Tutorial |

**Total Categories**: 9 unique categories
- Cooking (2 videos)
- Tutorial (4 videos)
- Entertainment (3 videos)
- Pets (1 video)
- Dance (1 video)
- Travel (2 videos)
- Vlog (2 videos)
- Fitness (1 video)
- Comedy (1 video)

## 🎨 Customization Tips

Want to change the look? Here's where to edit:

### Colors
**File**: `lib/main.dart`
```dart
colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
```
Change `Colors.deepPurple` to any color!

### Card Style
**File**: `lib/main.dart`
```dart
cardTheme: const CardThemeData(
  elevation: 2,  // Shadow depth
  shape: RoundedRectangleBorder(
    borderRadius: BorderRadius.all(Radius.circular(12)),  // Corner radius
  ),
),
```

### Platform Icons
**File**: `lib/widgets/platform_icon.dart`
- Change colors in `_getPlatformColor()`
- Change icons in `_getPlatformIcon()`

### Typography
**File**: `lib/main.dart`
Add `textTheme` to `ThemeData`:
```dart
textTheme: const TextTheme(
  headlineLarge: TextStyle(fontSize: 32),
  // ... customize more
),
```

## 🌈 Accessibility

- ✅ Sufficient color contrast (WCAG AA compliant)
- ✅ Touch targets meet minimum size (48dp)
- ✅ Semantic labels on icons
- ✅ Screen reader compatible
- ✅ Keyboard navigation support (web/desktop)
- ⚠️ Not yet tested with actual screen readers

## 📱 Responsive Behavior

### Mobile (< 600px width)
- 1-2 column grid
- Full-width expansion tiles
- Compact app bar
- Bottom-safe area padding

### Tablet (600-1200px width)
- 2-3 column grid
- Side-by-side dialogs possible
- More whitespace

### Desktop (> 1200px width)
- 3-4 column grid
- Max content width to prevent stretching
- Mouse hover effects
- Keyboard shortcuts ready

---

**Pro Tip**: Run `flutter run` and interact with the app to see all these elements in action! The mock data provides a great playground to explore all features.
