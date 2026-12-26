public import GitHub
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ActionsRepositoryPermissions: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        public var allowedActions: GitHub.ActionsRepositoryPermissions.AllowedActions?
        public var selectedActionsUrl: Swift.String?
        public var shaPinningRequired: Bool?

        public init(enabled: Bool, allowedActions: GitHub.ActionsRepositoryPermissions.AllowedActions? = nil, selectedActionsUrl: Swift.String? = nil, shaPinningRequired: Bool? = nil) {
            self.enabled = enabled
            self.allowedActions = allowedActions
            self.selectedActionsUrl = selectedActionsUrl
            self.shaPinningRequired = shaPinningRequired
        }
    }
}

extension GitHub.ActionsRepositoryPermissions.AllowedActions {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "all": .all
            case "local_only": .localOnly
            case "selected": .selected
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .all: "all"
        case .localOnly: "local_only"
        case .selected: "selected"
        case .other(let value): value
        }
    }
}

extension GitHub.ActionsRepositoryPermissions {
    public enum AllowedActions: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case localOnly
        case selected
        case other(Swift.String)
    }
}
