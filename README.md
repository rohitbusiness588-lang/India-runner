# India Runner — Godot 4 project

This package repairs the uploaded source and adds a playable 3D runner foundation, Firebase REST authentication/leaderboard/daily-reward client, Cloud Functions backend, and an AdMob adapter boundary.

## Important status
- The offline runner/gameplay is implemented in the Godot source.
- Firebase client calls require your Firebase Web API key and deployed Cloud Functions URL.
- Google Sign-In requires a native Android Credential Manager / Google Sign-In plugin and OAuth client setup. This package supports Firebase email/password and anonymous auth immediately after Firebase config; Google ID-token exchange is prepared, but the native token provider must be installed/configured.
- Real AdMob ads require the native Godot AdMob plugin, your AdMob App ID and ad unit IDs. The script intentionally does not fake ad completion.
- Cloud Functions must be deployed to your own Firebase project. No private keys or account credentials are included.
- This source ZIP is not a signed APK. Godot Android export templates, Android SDK/JDK, Firebase project configuration and plugin binaries are required to build/test Android.

## Quick setup
1. Open this folder in Godot 4.2+ (recommended 4.4+).
2. Create a Firebase project. Enable Authentication (Anonymous and Email/Password; Google after OAuth setup) and Firestore.
3. In `scripts/firebase_client.gd`, set `FIREBASE_API_KEY` and `FUNCTIONS_BASE_URL`.
4. Deploy `backend/functions` using Firebase CLI (`npm install`, then `firebase deploy --only functions,firestore:rules`). See `backend/README.md`.
5. For Google login, install a compatible native Google Sign-In plugin and call `FirebaseClient.sign_in_with_google_id_token(id_token)`. The Google ID token must be obtained from Android Credential Manager; never put OAuth client secrets in the game.
6. Install the Godot AdMob plugin compatible with your Godot version and Android export. Set your App ID and ad unit IDs in `scripts/ads_manager.gd`; wire plugin callbacks as documented by that plugin. Until then ads remain unavailable and no reward is granted.
7. Run the project in Godot. Test ads only with Google test ad units. Do not click live ads yourself.

## Game controls
- Swipe left/right: change lane
- Swipe up: jump
- Swipe down: slide
- Keyboard: arrows and Space (editor testing)

## Reward/security design
- Daily reward is awarded only by an authenticated Cloud Function transaction using server time.
- High scores are submitted to a server function; leaderboard is read from Firestore.
- Rewarded-ad coins are granted only by the AdMob Server-Side Verification callback after signature verification. Client-side ad close/reward signals do not credit coins.
- Never trust a score or coin amount sent by the client for payouts. This starter still accepts submitted score values for leaderboard; production anti-cheat validation (run telemetry / plausibility checks) must be added before any real-value prizes.
