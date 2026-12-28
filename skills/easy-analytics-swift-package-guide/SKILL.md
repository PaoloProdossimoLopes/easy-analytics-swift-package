---
name: easy-analytics-swift-package-guide
description: >
  Use when integrating or testing EasyAnalytics in a SwiftPM app, tracking
  events from a feature module, or sending them to PostHog.
---

# Integrate EasyAnalytics

## Select products

Check the consumer's manifest and existing PostHog setup first. EasyAnalytics
uses Swift 6.4+ and supports iOS 15+, macOS 12+, watchOS 10+, tvOS 15+ and
visionOS 1+. Reuse an existing package reference.

```swift
.package(url: "https://github.com/PaoloProdossimoLopes/easy-analytics-swift-package.git", from: "0.1.0")
```

- Link `.product(name: "EasyAnalytics", package: "easy-analytics-swift-package")`
  to each feature or test target that tracks events.
- Link `EasyPostHogAnalytics` from the same package to the app only. It
  reexports `EasyAnalytics`.

## Track events from a feature

In a feature such as `Checkout`, accept `any Analytics`. Keep secrets and
personal data out of event names and parameters.

```swift
import EasyAnalytics

public struct Checkout {
    private let analytics: any Analytics

    public init(analytics: any Analytics) {
        self.analytics = analytics
    }

    public func submit(itemCount: Int) {
        analytics.trackEvent(Event(name: "checkout:submit", parameters: ["item_count": "\(itemCount)"]))
    }
}
```

Parameters are strings. Pass `[:]` when an event has none.

## Choose the destination

Add `PostHogProjectToken` to the app's `Info.plist`, plus `PostHogHost` if the
project does not use the SDK's default host. Create the adapter once at the app
entry point, because the initializer configures `PostHogSDK.shared`. It turns off
PostHog's automatic lifecycle and screen view events, so track the ones you need.

```swift
import Checkout
import EasyPostHogAnalytics

let analytics = EasyPostHogAnalytics(bundle: .main)
Checkout(analytics: analytics).submit(itemCount: 2)
```

If the app already calls `PostHogSDK.shared.setup(_:)`, leave
`PostHogProjectToken` out of the `Info.plist`. The adapter then uses the shared
SDK as configured. If nothing configures the SDK, events are not sent.

## Verify

Test features with a double and do not send test data to a live project. This
example uses [EasyMock](https://github.com/PaoloProdossimoLopes/easy-mock-swift-package).
Add it to the package dependencies and link
`.product(name: "EasyMock", package: "easy-mock-swift-package")` to the test target.

```swift
.package(url: "https://github.com/PaoloProdossimoLopes/easy-mock-swift-package.git", from: "0.2.0")
```

```swift
import Checkout
import EasyAnalytics
import EasyMock
import Testing

struct AnalyticsDouble: Analytics {
    let trackEventMock = Mock<Event, Void>()

    func trackEvent(_ event: Event) {
        trackEventMock.synchronize(event)
    }
}

@Test
func `should track the number of items submitted`() {
    let analytics = AnalyticsDouble()

    Checkout(analytics: analytics).submit(itemCount: 2)

    #expect(analytics.trackEventMock.spies == [
        Event(name: "checkout:submit", parameters: ["item_count": "2"])
    ])
}
```
