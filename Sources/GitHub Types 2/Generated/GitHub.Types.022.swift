public import GitHub
public import GitHub_Types_1
public import JSON
public import JSON_Macros

extension GitHub {
    public enum ActionsPolicyOrgConditions: Hashable, Sendable, JSON.Coded {
        indirect case repositoryRulesetConditionsRepositoryNameTarget(GitHub.ActionsPolicyOrgConditions.RepositoryRulesetConditionsRepositoryNameTarget)
        indirect case repositoryRulesetConditionsRepositoryIdTarget(GitHub.ActionsPolicyOrgConditions.RepositoryRulesetConditionsRepositoryIdTarget)
        indirect case repositoryRulesetConditionsRepositoryPropertyTarget(GitHub.ActionsPolicyOrgConditions.RepositoryRulesetConditionsRepositoryPropertyTarget)
        case other(JSON)
    }
}

extension GitHub.ActionsPolicyOrgConditions.RepositoryRulesetConditionsRepositoryNameTarget {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RepositoryName: Hashable, Sendable, JSON.Coded {
        public var include: [Swift.String]?
        public var exclude: [Swift.String]?
        public var protected: Bool?

        public init(include: [Swift.String]? = nil, exclude: [Swift.String]? = nil, protected: Bool? = nil) {
            self.include = include
            self.exclude = exclude
            self.protected = protected
        }
    }
}

extension GitHub.ActionsPolicyOrgConditions.RepositoryRulesetConditionsRepositoryNameTarget {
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

extension GitHub.ActionsPolicyOrgConditions.RepositoryRulesetConditionsRepositoryIdTarget {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RepositoryId: Hashable, Sendable, JSON.Coded {
        public var repositoryIds: [Int64]?

        public init(repositoryIds: [Int64]? = nil) {
            self.repositoryIds = repositoryIds
        }
    }
}

extension GitHub.ActionsPolicyOrgConditions.RepositoryRulesetConditionsRepositoryIdTarget {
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

extension GitHub.ActionsPolicyOrgConditions.RepositoryRulesetConditionsRepositoryPropertyTarget {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RepositoryProperty: Hashable, Sendable, JSON.Coded {
        public var include: [GitHub.RepositoryRulesetConditionsRepositoryPropertySpec]?
        public var exclude: [GitHub.RepositoryRulesetConditionsRepositoryPropertySpec]?

        public init(include: [GitHub.RepositoryRulesetConditionsRepositoryPropertySpec]? = nil, exclude: [GitHub.RepositoryRulesetConditionsRepositoryPropertySpec]? = nil) {
            self.include = include
            self.exclude = exclude
        }
    }
}

extension GitHub.ActionsPolicyOrgConditions.RepositoryRulesetConditionsRepositoryPropertyTarget {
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

extension GitHub.ActionsPolicyOrgConditions {
    public static var coder: GitHub.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && GitHub.has(json, ["repository_name"]) {
                    return .repositoryRulesetConditionsRepositoryNameTarget(try GitHub.ActionsPolicyOrgConditions.RepositoryRulesetConditionsRepositoryNameTarget.coder.parse(json: json))
                }
                if json.isObject && GitHub.has(json, ["repository_id"]) {
                    return .repositoryRulesetConditionsRepositoryIdTarget(try GitHub.ActionsPolicyOrgConditions.RepositoryRulesetConditionsRepositoryIdTarget.coder.parse(json: json))
                }
                if json.isObject && GitHub.has(json, ["repository_property"]) {
                    return .repositoryRulesetConditionsRepositoryPropertyTarget(try GitHub.ActionsPolicyOrgConditions.RepositoryRulesetConditionsRepositoryPropertyTarget.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .repositoryRulesetConditionsRepositoryNameTarget(let value): try GitHub.ActionsPolicyOrgConditions.RepositoryRulesetConditionsRepositoryNameTarget.coder.json(value)
                case .repositoryRulesetConditionsRepositoryIdTarget(let value): try GitHub.ActionsPolicyOrgConditions.RepositoryRulesetConditionsRepositoryIdTarget.coder.json(value)
                case .repositoryRulesetConditionsRepositoryPropertyTarget(let value): try GitHub.ActionsPolicyOrgConditions.RepositoryRulesetConditionsRepositoryPropertyTarget.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension GitHub.ActionsPolicyOrgConditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RepositoryRulesetConditionsRepositoryNameTarget: Hashable, Sendable, JSON.Coded {
        public var repositoryName: GitHub.ActionsPolicyOrgConditions.RepositoryRulesetConditionsRepositoryNameTarget.RepositoryName
        public var workflowPath: GitHub.ActionsPolicyOrgConditions.RepositoryRulesetConditionsRepositoryNameTarget.WorkflowPath?

        public init(
            repositoryName: GitHub.ActionsPolicyOrgConditions.RepositoryRulesetConditionsRepositoryNameTarget.RepositoryName,
            workflowPath: GitHub.ActionsPolicyOrgConditions.RepositoryRulesetConditionsRepositoryNameTarget.WorkflowPath? = nil
        ) {
            self.repositoryName = repositoryName
            self.workflowPath = workflowPath
        }
    }
}

extension GitHub.ActionsPolicyOrgConditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RepositoryRulesetConditionsRepositoryIdTarget: Hashable, Sendable, JSON.Coded {
        public var repositoryId: GitHub.ActionsPolicyOrgConditions.RepositoryRulesetConditionsRepositoryIdTarget.RepositoryId
        public var workflowPath: GitHub.ActionsPolicyOrgConditions.RepositoryRulesetConditionsRepositoryIdTarget.WorkflowPath?

        public init(
            repositoryId: GitHub.ActionsPolicyOrgConditions.RepositoryRulesetConditionsRepositoryIdTarget.RepositoryId,
            workflowPath: GitHub.ActionsPolicyOrgConditions.RepositoryRulesetConditionsRepositoryIdTarget.WorkflowPath? = nil
        ) {
            self.repositoryId = repositoryId
            self.workflowPath = workflowPath
        }
    }
}

extension GitHub.ActionsPolicyOrgConditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RepositoryRulesetConditionsRepositoryPropertyTarget: Hashable, Sendable, JSON.Coded {
        public var repositoryProperty: GitHub.ActionsPolicyOrgConditions.RepositoryRulesetConditionsRepositoryPropertyTarget.RepositoryProperty
        public var workflowPath: GitHub.ActionsPolicyOrgConditions.RepositoryRulesetConditionsRepositoryPropertyTarget.WorkflowPath?

        public init(
            repositoryProperty: GitHub.ActionsPolicyOrgConditions.RepositoryRulesetConditionsRepositoryPropertyTarget.RepositoryProperty,
            workflowPath: GitHub.ActionsPolicyOrgConditions.RepositoryRulesetConditionsRepositoryPropertyTarget.WorkflowPath? = nil
        ) {
            self.repositoryProperty = repositoryProperty
            self.workflowPath = workflowPath
        }
    }
}
