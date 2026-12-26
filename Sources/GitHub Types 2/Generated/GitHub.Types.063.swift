public import GitHub
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReviewCustomGatesStateRequired: Hashable, Sendable, JSON.Coded {
        public var environmentName: Swift.String
        public var state: GitHub.ReviewCustomGatesStateRequired.State
        public var comment: Swift.String?

        public init(environmentName: Swift.String, state: GitHub.ReviewCustomGatesStateRequired.State, comment: Swift.String? = nil) {
            self.environmentName = environmentName
            self.state = state
            self.comment = comment
        }
    }
}

extension GitHub.ReviewCustomGatesStateRequired.State {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "approved": .approved
            case "rejected": .rejected
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .approved: "approved"
        case .rejected: "rejected"
        case .other(let value): value
        }
    }
}

extension GitHub.ReviewCustomGatesStateRequired {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case approved
        case rejected
        case other(Swift.String)
    }
}
