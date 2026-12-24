extension GitHub.API.Repository.Security.Attachment {
    @frozen public struct State: RawRepresentable, Hashable, Sendable {
        public let rawValue: String

        public init(rawValue: String) {
            self.rawValue = rawValue
        }
    }
}

extension GitHub.API.Repository.Security.Attachment.State {
    public static var attached: Self { .init(rawValue: "attached") }

    public static var attaching: Self { .init(rawValue: "attaching") }

    public static var detached: Self { .init(rawValue: "detached") }

    public static var removed: Self { .init(rawValue: "removed") }

    public static var enforced: Self { .init(rawValue: "enforced") }

    public static var failed: Self { .init(rawValue: "failed") }

    public static var updating: Self { .init(rawValue: "updating") }

    public static var removedByEnterprise: Self { .init(rawValue: "removed_by_enterprise") }
}
