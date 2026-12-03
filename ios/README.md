# Thailand Dec 2026 — iPhone App Installation Guide

You have **two ways** to install the Thailand Trip app on your iPhone temporarily for the trip:

---

## Option 1 (Recommended — 10 Seconds, No Xcode, Never Expires): iOS Offline Web App (PWA)

1. Open **Safari** on your iPhone and go to:  
   **https://buddhimal.github.io/Thailand/**
2. Tap the **Share** button (`⬆` at the bottom of Safari).
3. Scroll down and tap **Add to Home Screen** → tap **Add**.
4. Open **Thailand 26** once while online so the offline Service Worker caches everything.

**Why this is best for your 6-day trip:**
- Installs a full-screen Home Screen app icon (no Safari URL bar).
- Works **100% offline** (on the plane or without roaming) via `sw.js`.
- Syncs checkmarks, theme, and saved social posts across phones via Firebase Cloud Sync.
- **Does not expire after 7 days** (unlike free Apple ID Xcode sideloading).
- Remove it anytime by long-pressing the icon → **Delete Bookmark**.

---

## Option 2 (Native Xcode SwiftUI Wrapper — Requires Xcode + USB Cable)

This folder (`ios/ThailandTrip/ThailandTrip.xcodeproj`) contains a native SwiftUI + `WKWebView` iOS app that:
- Loads `https://buddhimal.github.io/Thailand/` live with pull-to-refresh.
- Automatically embeds the latest `index.html` into the app bundle as an offline fallback (`offline.html`).
- Opens Google Maps Directions, Instagram, TikTok, and YouTube links directly in their native iOS apps.

### Steps to Install via Xcode
1. Install **Xcode** from the Mac App Store (if not installed).
2. Open `ios/ThailandTrip/ThailandTrip.xcodeproj` in Xcode.
3. Click the **ThailandTrip** project → **ThailandTrip** target → **Signing & Capabilities**:
   - Sign in with your Apple ID and select your **Personal Team**.
   - If Xcode says the bundle identifier is taken, change `com.buddhimal.thailand2026` to any unique reverse-DNS string (e.g. `com.buddhimal.thailand2026.trip`).
4. Connect your iPhone via USB cable and enable **Developer Mode** on iPhone (`Settings → Privacy & Security → Developer Mode`).
5. Select your iPhone in Xcode’s top device bar and click **Run (`▶`)**.
6. On your iPhone, go to `Settings → General → VPN & Device Management` and trust your Apple ID developer profile.

> **Note:** Apps installed with a free Apple ID Personal Team automatically expire after **7 days**. After your trip, uninstall it like any normal iPhone app.
