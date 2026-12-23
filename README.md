# LEX CHAT — Flutter starter

This is an initial Arabic RTL UI prototype for an independent messaging app.

## Included
- Phone-number entry screen (country-code selector)
- OTP placeholder screen
- Chat list, tabs, and local demo conversation
- Navigation placeholders for customers, vault, and administration

## Important status
This is **not a production messenger** and does not send SMS, authenticate users,
sync messages, store customer records, or provide calls yet. The OTP step is a
demo navigation only. Do not use it to protect real accounts or customer data.

## Run
1. Install Flutter SDK and Android Studio.
2. Extract this project.
3. Run `flutter pub get`.
4. Run `flutter run` on an Android device/emulator.
5. To build a debug APK: `flutter build apk --debug`.
6. For release: configure Android signing, backend credentials, privacy policy,
   and security review before `flutter build apk --release`.

## Next integration phase
- Firebase Authentication phone verification (real SMS)
- Firestore data model and security rules
- Firebase Storage with access controls
- FCM notifications
- Server-side admin role provisioning; never hard-code the super-admin secret
- Message delivery/read states and abuse reporting
- End-to-end encryption design and independent security review
- WebRTC signaling and TURN infrastructure for calls

## Suggested roles
- `super_admin`: platform-wide administration, assigned server-side
- `moderator`: limited account and report management
- `user`: own profile and conversations
- `customer_manager`: only assigned customer records

The app should never expose private messages to admins by default. Admin powers
should focus on account lifecycle, abuse reports, and operational metadata.
