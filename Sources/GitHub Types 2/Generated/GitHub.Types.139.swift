public import GitHub
public import GitHub_Types_1
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RepositoryRuleRequiredStatusChecks: Hashable, Sendable, JSON.Coded {
        public let type: GitHub.RepositoryRuleRequiredStatusChecks.TypeValue
        public var parameters: GitHub.RepositoryRuleRequiredStatusChecks.Parameters?

        public init(parameters: GitHub.RepositoryRuleRequiredStatusChecks.Parameters? = nil) {
            self.parameters = parameters
            self.type = .requiredStatusChecks
        }

        private init(type: GitHub.RepositoryRuleRequiredStatusChecks.TypeValue, parameters: GitHub.RepositoryRuleRequiredStatusChecks.Parameters?) {
            self.type = type
            self.parameters = parameters
        }
    }
}

extension GitHub.RepositoryRuleRequiredStatusChecks.TypeValue {
    public var description: Swift.String { rawValue }
}

extension GitHub.RepositoryRuleRequiredStatusChecks {
    public enum TypeValue: Swift.String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case requiredStatusChecks = "required_status_checks"
    }
}

extension GitHub.RepositoryRuleRequiredStatusChecks {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Parameters: Hashable, Sendable, JSON.Coded {
        public var requiredStatusChecks: [GitHub.RepositoryRuleParamsStatusCheckConfiguration]
        public var strictRequiredStatusChecksPolicy: Bool
        public var doNotEnforceOnCreate: Bool?

        public init(requiredStatusChecks: [GitHub.RepositoryRuleParamsStatusCheckConfiguration], strictRequiredStatusChecksPolicy: Bool, doNotEnforceOnCreate: Bool? = nil) {
            self.requiredStatusChecks = requiredStatusChecks
            self.strictRequiredStatusChecksPolicy = strictRequiredStatusChecksPolicy
            self.doNotEnforceOnCreate = doNotEnforceOnCreate
        }
    }
}
