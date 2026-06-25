# Firebase config — provider flavor (Wasat Provider)

ضع هنا ملفات إعداد Firebase الخاصة بتطبيق المقدّم (bundle id: com.flutter.wasat.provider):

- google-services.json        ← من Firebase Console (Android app: com.flutter.wasat.provider)
- GoogleService-Info.plist    ← من Firebase Console (iOS app: com.flutter.wasat.provider)

بعد وضعهما، شغّل:  flutter pub run flutter_flavorizr
flavorizr هينسخهما تلقائيًا للأماكن الصحيحة لكل flavor.
