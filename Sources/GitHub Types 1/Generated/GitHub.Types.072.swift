public import GitHub
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RepositoryRulesetBypassActor: Hashable, Sendable, JSON.Coded {
        public var actorType: GitHub.RepositoryRulesetBypassActor.ActorType
        public var actorId: Int64?
        public var bypassMode: GitHub.RepositoryRulesetBypassActor.BypassMode?

        public init(actorType: GitHub.RepositoryRulesetBypassActor.ActorType, actorId: Int64? = nil, bypassMode: GitHub.RepositoryRulesetBypassActor.BypassMode? = nil) {
            self.actorType = actorType
            self.actorId = actorId
            self.bypassMode = bypassMode
        }
    }
}

extension GitHub.RepositoryRulesetBypassActor.ActorType {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "Integration": .integration
            case "OrganizationAdmin": .organizationAdmin
            case "RepositoryRole": .repositoryRole
            case "Team": .team
            case "DeployKey": .deployKey
            case "User": .user
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .integration: "Integration"
        case .organizationAdmin: "OrganizationAdmin"
        case .repositoryRole: "RepositoryRole"
        case .team: "Team"
        case .deployKey: "DeployKey"
        case .user: "User"
        case .other(let value): value
        }
    }
}

extension GitHub.RepositoryRulesetBypassActor.BypassMode {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "always": .always
            case "pull_request": .pullRequest
            case "exempt": .exempt
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .always: "always"
        case .pullRequest: "pull_request"
        case .exempt: "exempt"
        case .other(let value): value
        }
    }
}

extension GitHub.RepositoryRulesetBypassActor {
    public enum ActorType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case integration
        case organizationAdmin
        case repositoryRole
        case team
        case deployKey
        case user
        case other(Swift.String)
    }
}

extension GitHub.RepositoryRulesetBypassActor {
    public enum BypassMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case always
        case pullRequest
        case exempt
        case other(Swift.String)
    }
}
