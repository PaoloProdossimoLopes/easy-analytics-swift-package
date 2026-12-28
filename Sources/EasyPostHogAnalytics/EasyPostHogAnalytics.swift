@_exported import EasyAnalytics
import Foundation
import PostHog

/// Sends analytics events to PostHog using the app's shared SDK.
///
/// ```swift
/// let analytics = EasyPostHogAnalytics(bundle: .main)
/// analytics.trackEvent(Event(name: "app:open", parameters: [:]))
/// ```
public struct EasyPostHogAnalytics: Analytics {
    private let capture: @Sendable (String, [String: String]) -> Void

    /// Configures the shared PostHog SDK from the bundle's `Info.plist`.
    ///
    /// Reads `PostHogProjectToken` and the optional `PostHogHost`, which falls
    /// back to the SDK's default host. Automatic lifecycle and screen view events
    /// are turned off. When the token is missing or empty, the SDK is left as it
    /// is, so events are only sent if the app configures PostHog itself.
    ///
    /// If the shared SDK is already set up, it keeps its existing configuration
    /// and ignores these settings.
    ///
    /// - Parameter bundle: The bundle that holds the PostHog settings.
    public init(bundle: Bundle) {
        let info = bundle.infoDictionary
        if let token = info?["PostHogProjectToken"] as? String, !token.isEmpty {
            let host = info?["PostHogHost"] as? String ?? PostHogConfig.defaultHost
            let config = PostHogConfig(projectToken: token, host: host)
            config.captureApplicationLifecycleEvents = false
            config.captureScreenViews = false
            PostHogSDK.shared.setup(config)
        }

        self.init {
            PostHogSDK.shared.capture($0, properties: $1)
        }
    }

    init(capture: @escaping @Sendable (String, [String: String]) -> Void) {
        self.capture = capture
    }

    /// Captures the event with its original name and parameters.
    public func trackEvent(_ event: Event) {
        capture(event.name, event.parameters)
    }
}
