public import GitHub
public import GitHub_Types_1
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RepositoryRuleWorkflows: Hashable, Sendable, JSON.Coded {
        public let type: GitHub.RepositoryRuleWorkflows.TypeValue
        public var parameters: GitHub.RepositoryRuleWorkflows.Parameters?

        public init(parameters: GitHub.RepositoryRuleWorkflows.Parameters? = nil) {
            self.parameters = parameters
            self.type = .workflows
        }

        private init(type: GitHub.RepositoryRuleWorkflows.TypeValue, parameters: GitHub.RepositoryRuleWorkflows.Parameters?) {
            self.type = type
            self.parameters = parameters
        }
    }
}

extension GitHub.RepositoryRuleWorkflows.TypeValue {
    public var description: Swift.String { rawValue }
}

extension GitHub.RepositoryRuleWorkflows {
    public enum TypeValue: Swift.String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case workflows
    }
}

extension GitHub.RepositoryRuleWorkflows {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Parameters: Hashable, Sendable, JSON.Coded {
        public var workflows: [GitHub.RepositoryRuleParamsWorkflowFileReference]
        public var doNotEnforceOnCreate: Bool?

        public init(workflows: [GitHub.RepositoryRuleParamsWorkflowFileReference], doNotEnforceOnCreate: Bool? = nil) {
            self.workflows = workflows
            self.doNotEnforceOnCreate = doNotEnforceOnCreate
        }
    }
}
