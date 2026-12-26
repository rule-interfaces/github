public import GitHub
public import JSON
public import JSON_Macros

extension GitHub {
    public enum ActionsPolicyRepoConditions: Hashable, Sendable, JSON.Coded {
        indirect case object(JSON)
        indirect case actionsPolicyWorkflowPathCondition(GitHub.ActionsPolicyRepoConditions.ActionsPolicyWorkflowPathCondition)
        case other(JSON)
    }
}

extension GitHub.ActionsPolicyRepoConditions.ActionsPolicyWorkflowPathCondition {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkflowPath: Hashable, Sendable, JSON.Coded {
        public var include: [Swift.String]
        public var exclude: [Swift.String]

        public init(include: [Swift.String], exclude: [Swift.String]) {
            self.include = include
            self.exclude = exclude
        }
    }
}

extension GitHub.ActionsPolicyRepoConditions {
    public static var coder: GitHub.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && GitHub.has(json, ["workflow_path"]) {
                    return .actionsPolicyWorkflowPathCondition(try GitHub.ActionsPolicyRepoConditions.ActionsPolicyWorkflowPathCondition.coder.parse(json: json))
                }
                if json.isObject { return .object(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try JSON.coder.json(value)
                case .actionsPolicyWorkflowPathCondition(let value): try GitHub.ActionsPolicyRepoConditions.ActionsPolicyWorkflowPathCondition.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension GitHub.ActionsPolicyRepoConditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ActionsPolicyWorkflowPathCondition: Hashable, Sendable, JSON.Coded {
        public var workflowPath: GitHub.ActionsPolicyRepoConditions.ActionsPolicyWorkflowPathCondition.WorkflowPath

        public init(workflowPath: GitHub.ActionsPolicyRepoConditions.ActionsPolicyWorkflowPathCondition.WorkflowPath) {
            self.workflowPath = workflowPath
        }
    }
}
