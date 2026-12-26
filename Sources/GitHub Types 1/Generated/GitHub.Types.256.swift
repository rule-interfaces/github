public import GitHub
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ActionsRuleParamsActor: Hashable, Sendable, JSON.Coded {
        public var id: Int64
        public var type: GitHub.ActionsRuleParamsActor.TypeValue

        public init(id: Int64, type: GitHub.ActionsRuleParamsActor.TypeValue) {
            self.id = id
            self.type = type
        }
    }
}

extension GitHub.ActionsRuleParamsActor.TypeValue {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "User": .user
            case "Bot": .bot
            case "Team": .team
            case "BusinessTeam": .businessTeam
            case "EnterpriseTeam": .enterpriseTeam
            case "IntegrationInstallation": .integrationInstallation
            case "App": .app
            case "RepositoryRole": .repositoryRole
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .user: "User"
        case .bot: "Bot"
        case .team: "Team"
        case .businessTeam: "BusinessTeam"
        case .enterpriseTeam: "EnterpriseTeam"
        case .integrationInstallation: "IntegrationInstallation"
        case .app: "App"
        case .repositoryRole: "RepositoryRole"
        case .other(let value): value
        }
    }
}

extension GitHub.ActionsRuleParamsActor {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case user
        case bot
        case team
        case businessTeam
        case enterpriseTeam
        case integrationInstallation
        case app
        case repositoryRole
        case other(Swift.String)
    }
}
