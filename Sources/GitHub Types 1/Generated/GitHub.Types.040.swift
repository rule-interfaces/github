public import GitHub
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ActionsOrganizationPermissions: Hashable, Sendable, JSON.Coded {
        public var enabledRepositories: GitHub.ActionsOrganizationPermissions.EnabledRepositories
        public var selectedRepositoriesUrl: Swift.String?
        public var allowedActions: GitHub.ActionsOrganizationPermissions.AllowedActions?
        public var selectedActionsUrl: Swift.String?
        public var shaPinningRequired: Bool?

        public init(
            enabledRepositories: GitHub.ActionsOrganizationPermissions.EnabledRepositories,
            selectedRepositoriesUrl: Swift.String? = nil,
            allowedActions: GitHub.ActionsOrganizationPermissions.AllowedActions? = nil,
            selectedActionsUrl: Swift.String? = nil,
            shaPinningRequired: Bool? = nil
        ) {
            self.enabledRepositories = enabledRepositories
            self.selectedRepositoriesUrl = selectedRepositoriesUrl
            self.allowedActions = allowedActions
            self.selectedActionsUrl = selectedActionsUrl
            self.shaPinningRequired = shaPinningRequired
        }
    }
}

extension GitHub.ActionsOrganizationPermissions.EnabledRepositories {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "all": .all
            case "none": .none
            case "selected": .selected
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .all: "all"
        case .none: "none"
        case .selected: "selected"
        case .other(let value): value
        }
    }
}

extension GitHub.ActionsOrganizationPermissions.AllowedActions {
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

extension GitHub.ActionsOrganizationPermissions {
    public enum EnabledRepositories: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case none
        case selected
        case other(Swift.String)
    }
}

extension GitHub.ActionsOrganizationPermissions {
    public enum AllowedActions: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case localOnly
        case selected
        case other(Swift.String)
    }
}
