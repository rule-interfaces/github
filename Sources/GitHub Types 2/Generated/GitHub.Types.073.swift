public import GitHub
public import GitHub_Types_1
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CodeSecurityConfigurationForRepository: Hashable, Sendable, JSON.Coded {
        public var status: GitHub.CodeSecurityConfigurationForRepository.Status?
        public var configuration: GitHub.CodeSecurityConfiguration?

        public init(status: GitHub.CodeSecurityConfigurationForRepository.Status? = nil, configuration: GitHub.CodeSecurityConfiguration? = nil) {
            self.status = status
            self.configuration = configuration
        }
    }
}

extension GitHub.CodeSecurityConfigurationForRepository.Status {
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

extension GitHub.CodeSecurityConfigurationForRepository {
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
