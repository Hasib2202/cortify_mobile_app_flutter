# Cortify Mobile — Flutter CLAUDE.md

## What is this?
Flutter mobile port of Cortify — real-time conversation intelligence platform.
Dark glassmorphism design. Facebook Messenger-style floating overlay for live analysis.

## Backend
- **Auth API**: `POST https://app.cortify.ai/api/desktop/v1/auth/login` → `{email, password}` → returns Supabase session JWT
- **Refresh**: `POST https://app.cortify.ai/api/desktop/v1/auth/refresh`
- **Analysis APIs**: `http://t4440o84sc4c8c0w8wg4ossk.5.161.237.174.sslip.io/api/listen/`

## Design System
- Background: `#1C1C1E` (Apple dark)
- Glass cards: white 8% opacity + backdrop blur
- Accent: `#6C63FF` (purple)
- Text primary: `#FFFFFF`, secondary: `#8E8E93`
- Font: SF Pro Display / System default
- Dark mode only. Never hardcode colors — use `AppColors`.

## Architecture
```
lib/
  core/
    theme/         # AppColors, AppTheme, AppTextStyles
    services/      # AuthService, ListenService, ApiClient
    models/        # User, Session, AnalysisResult
    utils/         # SecureStorage, constants
  features/
    auth/
      screens/     # SplashScreen, LoginScreen
      providers/   # AuthProvider
    listen/
      screens/     # ListenScreen, ResultsScreen
      providers/   # ListenProvider
      widgets/     # FloatingBubble, AnalysisPanel
  navigation/
    app_router.dart
  main.dart
```

## State Management
- `provider` package. One provider per feature domain.
- `AuthProvider` — user session, login/logout
- `ListenProvider` — recording state, analysis results

## Rules
- Null safety everywhere
- No hardcoded colors — use `AppColors`
- Async/await + try-catch on all API calls
- `flutter_secure_storage` for JWT — never use SharedPreferences for tokens

---

## Implementation Plan

### Phase 1 — Auth ✅ (current)
- [x] Design system (AppColors, AppTheme)
- [x] SplashScreen
- [x] LoginScreen (email + password)
- [x] AuthService → POST /api/desktop/v1/auth/login
- [x] SecureStorage for JWT
- [x] AuthProvider + routing based on auth state

### Phase 2 — Listen & Analyze (next)
- [ ] HomeScreen with bottom nav
- [ ] ListenScreen — start/stop recording
- [ ] `record` package for mic capture
- [ ] `flutter_overlay_window` — Messenger-style floating bubble (Android)
- [ ] Floating bubble: draggable, expandable, shows live transcript
- [ ] POST captured audio to `/api/listen/categorize`
- [ ] ResultsScreen — summary, key points, fact checks
- [ ] In-app floating widget for iOS (system overlay not available)

### Phase 3 — Decode Mode
- [ ] Real-time technique detection overlay
- [ ] XP / streak gamification widgets

### Phase 4 — AI Training
- [ ] Interrogation, Sales, Story, Custom modes

### Phase 5 — Session History
- [ ] Analysis hub — browse, search, export

---

## Key Packages
| Package | Purpose |
|---|---|
| `dio` | HTTP client |
| `flutter_secure_storage` | JWT storage |
| `provider` | State management |
| `flutter_animate` | Animations |
| `google_fonts` | Typography |
| `record` | Microphone audio capture |
| `flutter_overlay_window` | Floating bubble (Android) |
| `permission_handler` | Mic + overlay permissions |
| `go_router` | Navigation |
