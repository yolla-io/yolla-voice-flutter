## 0.3.0

- Built on the native SDKs 0.3.0. The caller's number from the call token (`cli`) is now the SIP user of the call
  (From, To and Contact of REGISTER, From and Contact of INVITE), exactly as the token has it; the call ID (`jti`) is
  sent only inside the token.
- A call token without a caller number (no `cli`, or `anonymous`) places no call: `connect` throws `invalid_token`
  before the user is asked for permissions and before the system's call screen is involved.

## 0.2.1

- Built on the iOS SDK 0.2.1, which no longer ends the app when the server sends a time too long to hold; the
  Android SDK is 0.2.0, as before.
- The Swift package takes patch releases of the iOS SDK only, as the podspec does: a new minor version of the SDK
  comes with a new version of the plugin.
- README: how to add the SDK's Maven repository when the app's `settings.gradle` declares the repositories itself,
  and which audio routes there are on Android 7 (the earpiece and the speaker; a Bluetooth headset is not used).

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
