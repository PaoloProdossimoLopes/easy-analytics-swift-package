/// Sends events to an analytics destination.
///
/// Inject it into a feature so the app can choose the destination.
///
/// ```swift
/// func openHome(analytics: any Analytics) {
///     analytics.trackEvent(Event(name: "home:screen_view", parameters: ["screen_name": "home"]))
/// }
/// ```
public nonisolated protocol Analytics: Sendable {
    /// Records an event. Delivery depends on the destination.
    ///
    /// - Parameter event: The event to record.
    func trackEvent(_ event: Event)
}
