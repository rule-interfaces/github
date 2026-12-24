extension GitHub.API.Webhook.Repository {
    @frozen public struct Action: RawRepresentable, Hashable, Sendable {
        public let rawValue: String

        public init(rawValue: String) {
            self.rawValue = rawValue
        }
    }
}

extension GitHub.API.Webhook.Repository.Action: LosslessStringConvertible {
    public init?(_ description: String) {
        guard !description.isEmpty else { return nil }
        self.init(rawValue: description)
    }

    public var description: String { rawValue }
}

extension GitHub.API.Webhook.Repository.Action: ExpressibleByStringLiteral {
    public init(stringLiteral value: String) {
        self.init(rawValue: value)
    }
}

extension GitHub.API.Webhook.Repository.Action {
    public static var created: Self { "created" }
    public static var deleted: Self { "deleted" }
    public static var renamed: Self { "renamed" }
    public static var transferred: Self { "transferred" }
    public static var archived: Self { "archived" }
    public static var unarchived: Self { "unarchived" }
    public static var privatized: Self { "privatized" }
    public static var publicized: Self { "publicized" }
}
