# Firebase backend setup

1. Install Node.js 22 and Firebase CLI.
2. In Firebase Console create a project; enable Authentication providers (Anonymous, Email/Password; Google once OAuth is configured) and create Firestore in production mode.
3. From this `backend` folder run:
   - `firebase login`
   - `firebase use --add` (select your project)
   - `cd functions && npm install && cd ..`
   - `firebase deploy --only functions,firestore:rules`
4. Copy the deployed region URL into `FUNCTIONS_BASE_URL` in `scripts/firebase_client.gd`. Enable App Check and configure the app's provider before production; the callable functions enforce it.
5. Enable Anonymous and Email/Password in Firebase Authentication. For Google sign-in, configure OAuth consent/client IDs, SHA-1/SHA-256 fingerprints, and install a Godot Android Google Credential Manager plugin. Pass its Google ID token to `FirebaseClient.sign_in_with_google_id_token`.
6. Set `FIREBASE_API_KEY` and project ID in the client script. Firebase API key is a public app identifier; restrict it to the Android app in Google Cloud Console where applicable. Never ship service-account credentials.

## Important SSV note
Before production, validate AdMob's current SSV verifier key JSON schema and ECDSA signature algorithm against a real test callback. The included handler is a starting implementation and must pass a signed test callback before any reward is enabled. Set AdMob's SSV callback URL to the deployed `admobSsv` function and set the rewarded ad's custom data to the authenticated Firebase UID. Do not grant rewards from the in-app reward signal.
