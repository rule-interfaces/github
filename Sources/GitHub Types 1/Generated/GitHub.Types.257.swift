public import GitHub
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RepositoryRuleParamsActor: Hashable, Sendable, JSON.Coded {
        public var id: Int64
        public var type: GitHub.RepositoryRuleParamsActor.TypeValue

        public init(id: Int64, type: GitHub.RepositoryRuleParamsActor.TypeValue) {
            self.id = id
            self.type = type
        }
    }
}

extension GitHub.RepositoryRuleParamsActor.TypeValue {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "User": .user
            case "Team": .team
            case "IntegrationInstallation": .integrationInstallation
            case "RepositoryRole": .repositoryRole
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .user: "User"
        case .team: "Team"
        case .integrationInstallation: "IntegrationInstallation"
        case .repositoryRole: "RepositoryRole"
        case .other(let value): value
        }
    }
}

extension GitHub.RepositoryRuleParamsActor {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case user
        case team
        case integrationInstallation
        case repositoryRole
        case other(Swift.String)
    }
}
