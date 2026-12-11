#
# The iOS side of the Yolla Voice plugin for apps that take their plugins through CocoaPods. The same sources as the
# Swift package next to it (yolla_voice/Package.swift), which Flutter uses when Swift Package Manager is on.
#
# The Yolla Voice iOS SDK is not in the CocoaPods trunk: the app's Podfile names its podspec by address, with the
# version this plugin asks for below (see "CocoaPods" in the README).
#
Pod::Spec.new do |s|
  s.name             = 'yolla_voice'
  s.version          = '0.3.0'
  s.summary          = 'Phone calls from a Flutter app through the Yolla voice platform.'
  s.homepage         = 'https://github.com/yolla-io/yolla-voice-flutter'
  s.license          = { :type => 'Commercial', :file => '../LICENSE' }
  s.author           = 'Yolla Calls International OÜ'
  s.source           = { :path => '.' }
  s.source_files     = 'yolla_voice/Sources/yolla_voice/**/*.swift'
  s.resource_bundles = { 'yolla_voice_privacy' => ['yolla_voice/Sources/yolla_voice/PrivacyInfo.xcprivacy'] }

  s.platform         = :ios, '15.0'
  s.swift_version    = '5.9'
  s.dependency 'Flutter'
  # The same range as the Swift package's (yolla_voice/Package.swift, `.upToNextMinor`): 0.3.0 and the patch releases after it.
  s.dependency 'YollaVoiceSDK', '~> 0.3.0'

  # Flutter.framework has no i386 slice.
  s.pod_target_xcconfig = { 'DEFINES_MODULE' => 'YES', 'EXCLUDED_ARCHS[sdk=iphonesimulator*]' => 'i386' }
end
