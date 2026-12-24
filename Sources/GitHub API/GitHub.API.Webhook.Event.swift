public import IETF_RFC_9110

extension GitHub.API.Webhook {
    @frozen public struct Event: RawRepresentable, Hashable, Sendable {
        public let rawValue: String

        public init(rawValue: String) {
            self.rawValue = rawValue
        }
    }
}

extension GitHub.API.Webhook.Event: LosslessStringConvertible {
    public init?(_ description: String) {
        guard !description.isEmpty else { return nil }
        self.init(rawValue: description)
    }

    public var description: String { rawValue }
}

extension GitHub.API.Webhook.Event: ExpressibleByStringLiteral {
    public init(stringLiteral value: String) {
        self.init(rawValue: value)
    }
}

extension GitHub.API.Webhook.Event {
    public static var push: Self { "push" }
    public static var issues: Self { "issues" }
    public static var run: Self { "workflow_run" }
    public static var repository: Self { "repository" }

    public static var field: IETF.RFC.`9110`.Field.Name { .init(unchecked: "X-GitHub-Event") }
}
