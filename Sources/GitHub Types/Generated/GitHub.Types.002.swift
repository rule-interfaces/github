public import GitHub
public import GitHub_Types_2
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CodeSecurityConfigurationRepositories: Hashable, Sendable, JSON.Coded {
        public var status: GitHub.CodeSecurityConfigurationRepositories.Status?
        public var repository: GitHub.SimpleRepository?

        public init(status: GitHub.CodeSecurityConfigurationRepositories.Status? = nil, repository: GitHub.SimpleRepository? = nil) {
            self.status = status
            self.repository = repository
        }
    }
}

extension GitHub.CodeSecurityConfigurationRepositories.Status {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "attached": .attached
            case "attaching": .attaching
            case "detached": .detached
            case "removed": .removed
            case "enforced": .enforced
            case "failed": .failed
            case "updating": .updating
            case "removed_by_enterprise": .removedByEnterprise
            case "enterprise_enforced": .enterpriseEnforced
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .attached: "attached"
        case .attaching: "attaching"
        case .detached: "detached"
        case .removed: "removed"
        case .enforced: "enforced"
        case .failed: "failed"
        case .updating: "updating"
        case .removedByEnterprise: "removed_by_enterprise"
        case .enterpriseEnforced: "enterprise_enforced"
        case .other(let value): value
        }
    }
}

extension GitHub.CodeSecurityConfigurationRepositories {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case attached
        case attaching
        case detached
        case removed
        case enforced
        case failed
        case updating
        case removedByEnterprise
        case enterpriseEnforced
        case other(Swift.String)
    }
}
