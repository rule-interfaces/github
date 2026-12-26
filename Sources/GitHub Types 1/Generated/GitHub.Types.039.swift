public import GitHub
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ActionsGetDefaultWorkflowPermissions: Hashable, Sendable, JSON.Coded {
        public var defaultWorkflowPermissions: GitHub.ActionsGetDefaultWorkflowPermissions.DefaultWorkflowPermissions
        public var canApprovePullRequestReviews: Bool

        public init(defaultWorkflowPermissions: GitHub.ActionsGetDefaultWorkflowPermissions.DefaultWorkflowPermissions, canApprovePullRequestReviews: Bool) {
            self.defaultWorkflowPermissions = defaultWorkflowPermissions
            self.canApprovePullRequestReviews = canApprovePullRequestReviews
        }
    }
}

extension GitHub.ActionsGetDefaultWorkflowPermissions.DefaultWorkflowPermissions {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "read": .read
            case "write": .write
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .read: "read"
        case .write: "write"
        case .other(let value): value
        }
    }
}

extension GitHub.ActionsGetDefaultWorkflowPermissions {
    public enum DefaultWorkflowPermissions: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case read
        case write
        case other(Swift.String)
    }
}
