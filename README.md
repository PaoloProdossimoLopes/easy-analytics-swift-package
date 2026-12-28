**English** · [Português (Brasil)](i18n/README.pt-BR.md) · [Español](i18n/README.es.md)

[![Swift Package Manager](https://github.com/PaoloProdossimoLopes/easy-analytics-swift-package/actions/workflows/build_and_test_packages.yml/badge.svg)](https://github.com/PaoloProdossimoLopes/easy-analytics-swift-package/actions/workflows/build_and_test_packages.yml)

# EasyAnalytics

Track analytics events in Swift without tying your features to an analytics SDK.

Requires Swift 6.4+ and iOS 15+, macOS 12+, tvOS 15+, watchOS 10+ or visionOS 1+.

| Product | Purpose |
| --- | --- |
| `EasyAnalytics` | Defines the `Analytics` protocol and the `Event` type. |
| `EasyPostHogAnalytics` | Sends events to PostHog. |

## Installation

### Xcode

1. Choose **File → Add Package Dependencies…** and paste `https://github.com/PaoloProdossimoLopes/easy-analytics-swift-package.git`.
2. Set **Dependency Rule** to **Up to Next Major Version** and enter `0.1.0`.
3. Add `EasyPostHogAnalytics` to your app target and `EasyAnalytics` to the modules that only track events.

### Swift Package Manager

In `Package.swift`, add EasyAnalytics to the top-level `dependencies` array.

```swift
.package(
    url: "https://github.com/PaoloProdossimoLopes/easy-analytics-swift-package.git",
    from: "0.1.0"
)
```

Add the product to your target’s `dependencies` array. For modules that only track events, replace `EasyPostHogAnalytics` with `EasyAnalytics`.

```swift
.product(name: "EasyPostHogAnalytics", package: "easy-analytics-swift-package")
```

### Coding agents

Install the [integration guide](skills/easy-analytics-swift-package-guide/SKILL.md) in your project.

```sh
npx skills add PaoloProdossimoLopes/easy-analytics-swift-package --skill easy-analytics-swift-package-guide
```

## Usage

Add `PostHogProjectToken` to your app’s `Info.plist`. Set `PostHogHost` too if your project doesn’t use the SDK’s default host. Create `EasyPostHogAnalytics` once at app startup, because it configures `PostHogSDK.shared`. It turns off PostHog’s automatic lifecycle and screen view events, so track the ones you need.

```swift
import EasyPostHogAnalytics

let analytics = EasyPostHogAnalytics(bundle: .main)
analytics.trackEvent(Event(name: "home:screen_view", parameters: ["screen_name": "home"]))
```

Without a token, EasyPostHogAnalytics doesn’t configure the SDK. Events are only sent if your app [configures PostHog](https://posthog.com/docs/libraries/ios) itself.

## Development

Run these commands from the repository root.

```sh
swift build
swift test
xcodebuild -scheme EasyAnalytics-Package -destination 'platform=macOS' -testPlan EasyAnalytics test
```
