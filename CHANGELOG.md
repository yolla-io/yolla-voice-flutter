## 0.2.0

- iOS 15 and Android 7.0 (API 24) are the minimum now, instead of iOS 17 and Android 8.0. On Android 7 calls do not
  go through Telecom, which has self-managed calls from Android 8.
- CocoaPods: the plugin has a podspec; the app's `Podfile` names the podspec of the native iOS SDK by address (see
  the README).
- Built on the native SDKs 0.2.0.

## 0.1.0

The first version: outgoing calls through the Yolla voice platform with a call token, on iOS and Android.

- `VoiceClient`: `connect`, `hangup`, mute, hold, DTMF, call statistics, audio routes.
- The call as a stream of immutable snapshots (`VoiceClient.call`).
- CallKit on iOS; Telecom, the call notification and the foreground service on Android; the plugin asks for the
  permissions a call needs.
