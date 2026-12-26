public import GitHub
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ActionsWorkflowAccessToRepository: Hashable, Sendable, JSON.Coded {
        public var accessLevel: GitHub.ActionsWorkflowAccessToRepository.AccessLevel

        public init(accessLevel: GitHub.ActionsWorkflowAccessToRepository.AccessLevel) {
            self.accessLevel = accessLevel
        }
    }
}

extension GitHub.ActionsWorkflowAccessToRepository.AccessLevel {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "none": .none
            case "user": .user
            case "organization": .organization
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .none: "none"
        case .user: "user"
        case .organization: "organization"
        case .other(let value): value
        }
    }
}

extension GitHub.ActionsWorkflowAccessToRepository {
    public enum AccessLevel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case user
        case organization
        case other(Swift.String)
    }
}
