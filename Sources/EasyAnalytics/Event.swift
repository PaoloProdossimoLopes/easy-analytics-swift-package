/// Something that happened in the app, with the context needed to analyze it.
///
/// Keep secrets and personal data out of both the name and the parameters.
public struct Event: Sendable, Equatable {
    /// The name that identifies the event in the destination.
    public let name: String

    /// Additional context sent with the event.
    public let parameters: [String: String]

    /// Creates an event.
    ///
    /// - Parameters:
    ///   - name: The name that identifies the event.
    ///   - parameters: Additional context. Pass `[:]` when there is none.
    public init(name: String, parameters: [String: String]) {
        self.name = name
        self.parameters = parameters
    }
}
