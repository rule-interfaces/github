public import GitHub
public import GitHub_Types_1
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ActionsRuleRestrictActionsActors: Hashable, Sendable, JSON.Coded {
        public let type: GitHub.ActionsRuleRestrictActionsActors.TypeValue
        public var parameters: GitHub.ActionsRuleRestrictActionsActors.Parameters?

        public init(parameters: GitHub.ActionsRuleRestrictActionsActors.Parameters? = nil) {
            self.parameters = parameters
            self.type = .restrictActionsActors
        }

        private init(type: GitHub.ActionsRuleRestrictActionsActors.TypeValue, parameters: GitHub.ActionsRuleRestrictActionsActors.Parameters?) {
            self.type = type
            self.parameters = parameters
        }
    }
}

extension GitHub.ActionsRuleRestrictActionsActors.TypeValue {
    public var description: Swift.String { rawValue }
}

extension GitHub.ActionsRuleRestrictActionsActors {
    public enum TypeValue: Swift.String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case restrictActionsActors = "restrict_actions_actors"
    }
}

extension GitHub.ActionsRuleRestrictActionsActors {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Parameters: Hashable, Sendable, JSON.Coded {
        public var allowedActors: [GitHub.ActionsRuleParamsActor]

        public init(allowedActors: [GitHub.ActionsRuleParamsActor]) {
            self.allowedActors = allowedActors
        }
    }
}
