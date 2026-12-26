public import GitHub
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RepositoryRuleRequiredDeployments: Hashable, Sendable, JSON.Coded {
        public let type: GitHub.RepositoryRuleRequiredDeployments.TypeValue
        public var parameters: GitHub.RepositoryRuleRequiredDeployments.Parameters?

        public init(parameters: GitHub.RepositoryRuleRequiredDeployments.Parameters? = nil) {
            self.parameters = parameters
            self.type = .requiredDeployments
        }

        private init(type: GitHub.RepositoryRuleRequiredDeployments.TypeValue, parameters: GitHub.RepositoryRuleRequiredDeployments.Parameters?) {
            self.type = type
            self.parameters = parameters
        }
    }
}

extension GitHub.RepositoryRuleRequiredDeployments.TypeValue {
    public var description: Swift.String { rawValue }
}

extension GitHub.RepositoryRuleRequiredDeployments {
    public enum TypeValue: Swift.String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case requiredDeployments = "required_deployments"
    }
}

extension GitHub.RepositoryRuleRequiredDeployments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Parameters: Hashable, Sendable, JSON.Coded {
        public var requiredDeploymentEnvironments: [Swift.String]

        public init(requiredDeploymentEnvironments: [Swift.String]) {
            self.requiredDeploymentEnvironments = requiredDeploymentEnvironments
        }
    }
}
