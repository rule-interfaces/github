public import GitHub
public import GitHub_Types_1
public import JSON
public import JSON_Macros

extension GitHub {
    public enum ActionsPolicyEnterpriseConditions: Hashable, Sendable, JSON.Coded {
        indirect case organizationNameAndRepositoryName(GitHub.ActionsPolicyEnterpriseConditions.OrganizationNameAndRepositoryName)
        indirect case organizationNameAndRepositoryProperty(GitHub.ActionsPolicyEnterpriseConditions.OrganizationNameAndRepositoryProperty)
        indirect case organizationIdAndRepositoryName(GitHub.ActionsPolicyEnterpriseConditions.OrganizationIdAndRepositoryName)
        indirect case organizationIdAndRepositoryProperty(GitHub.ActionsPolicyEnterpriseConditions.OrganizationIdAndRepositoryProperty)
        indirect case organizationPropertyAndRepositoryName(GitHub.ActionsPolicyEnterpriseConditions.OrganizationPropertyAndRepositoryName)
        indirect case organizationPropertyAndRepositoryProperty(GitHub.ActionsPolicyEnterpriseConditions.OrganizationPropertyAndRepositoryProperty)
        case other(JSON)
    }
}

extension GitHub.ActionsPolicyEnterpriseConditions.OrganizationNameAndRepositoryName {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrganizationName: Hashable, Sendable, JSON.Coded {
        public var include: [Swift.String]?
        public var exclude: [Swift.String]?

        public init(include: [Swift.String]? = nil, exclude: [Swift.String]? = nil) {
            self.include = include
            self.exclude = exclude
        }
    }
}

extension GitHub.ActionsPolicyEnterpriseConditions.OrganizationNameAndRepositoryName {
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

extension GitHub.ActionsPolicyEnterpriseConditions.OrganizationNameAndRepositoryName {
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

extension GitHub.ActionsPolicyEnterpriseConditions.OrganizationNameAndRepositoryProperty {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrganizationName: Hashable, Sendable, JSON.Coded {
        public var include: [Swift.String]?
        public var exclude: [Swift.String]?

        public init(include: [Swift.String]? = nil, exclude: [Swift.String]? = nil) {
            self.include = include
            self.exclude = exclude
        }
    }
}

extension GitHub.ActionsPolicyEnterpriseConditions.OrganizationNameAndRepositoryProperty {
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

extension GitHub.ActionsPolicyEnterpriseConditions.OrganizationNameAndRepositoryProperty {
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

extension GitHub.ActionsPolicyEnterpriseConditions.OrganizationIdAndRepositoryName {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrganizationId: Hashable, Sendable, JSON.Coded {
        public var organizationIds: [Int64]?

        public init(organizationIds: [Int64]? = nil) {
            self.organizationIds = organizationIds
        }
    }
}

extension GitHub.ActionsPolicyEnterpriseConditions.OrganizationIdAndRepositoryName {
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

extension GitHub.ActionsPolicyEnterpriseConditions.OrganizationIdAndRepositoryName {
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

extension GitHub.ActionsPolicyEnterpriseConditions.OrganizationIdAndRepositoryProperty {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrganizationId: Hashable, Sendable, JSON.Coded {
        public var organizationIds: [Int64]?

        public init(organizationIds: [Int64]? = nil) {
            self.organizationIds = organizationIds
        }
    }
}

extension GitHub.ActionsPolicyEnterpriseConditions.OrganizationIdAndRepositoryProperty {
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

extension GitHub.ActionsPolicyEnterpriseConditions.OrganizationIdAndRepositoryProperty {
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

extension GitHub.ActionsPolicyEnterpriseConditions.OrganizationPropertyAndRepositoryName {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrganizationProperty: Hashable, Sendable, JSON.Coded {
        public var include: [GitHub.EnterpriseRulesetConditionsOrganizationPropertySpec]?
        public var exclude: [GitHub.EnterpriseRulesetConditionsOrganizationPropertySpec]?

        public init(include: [GitHub.EnterpriseRulesetConditionsOrganizationPropertySpec]? = nil, exclude: [GitHub.EnterpriseRulesetConditionsOrganizationPropertySpec]? = nil) {
            self.include = include
            self.exclude = exclude
        }
    }
}

extension GitHub.ActionsPolicyEnterpriseConditions.OrganizationPropertyAndRepositoryName {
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

extension GitHub.ActionsPolicyEnterpriseConditions.OrganizationPropertyAndRepositoryName {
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

extension GitHub.ActionsPolicyEnterpriseConditions.OrganizationPropertyAndRepositoryProperty {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrganizationProperty: Hashable, Sendable, JSON.Coded {
        public var include: [GitHub.EnterpriseRulesetConditionsOrganizationPropertySpec]?
        public var exclude: [GitHub.EnterpriseRulesetConditionsOrganizationPropertySpec]?

        public init(include: [GitHub.EnterpriseRulesetConditionsOrganizationPropertySpec]? = nil, exclude: [GitHub.EnterpriseRulesetConditionsOrganizationPropertySpec]? = nil) {
            self.include = include
            self.exclude = exclude
        }
    }
}

extension GitHub.ActionsPolicyEnterpriseConditions.OrganizationPropertyAndRepositoryProperty {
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

extension GitHub.ActionsPolicyEnterpriseConditions.OrganizationPropertyAndRepositoryProperty {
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

extension GitHub.ActionsPolicyEnterpriseConditions {
    public static var coder: GitHub.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && GitHub.has(json, ["organization_name", "repository_name"]) {
                    return .organizationNameAndRepositoryName(try GitHub.ActionsPolicyEnterpriseConditions.OrganizationNameAndRepositoryName.coder.parse(json: json))
                }
                if json.isObject && GitHub.has(json, ["organization_name", "repository_property"]) {
                    return .organizationNameAndRepositoryProperty(try GitHub.ActionsPolicyEnterpriseConditions.OrganizationNameAndRepositoryProperty.coder.parse(json: json))
                }
                if json.isObject && GitHub.has(json, ["organization_id", "repository_name"]) {
                    return .organizationIdAndRepositoryName(try GitHub.ActionsPolicyEnterpriseConditions.OrganizationIdAndRepositoryName.coder.parse(json: json))
                }
                if json.isObject && GitHub.has(json, ["organization_id", "repository_property"]) {
                    return .organizationIdAndRepositoryProperty(try GitHub.ActionsPolicyEnterpriseConditions.OrganizationIdAndRepositoryProperty.coder.parse(json: json))
                }
                if json.isObject && GitHub.has(json, ["organization_property", "repository_name"]) {
                    return .organizationPropertyAndRepositoryName(try GitHub.ActionsPolicyEnterpriseConditions.OrganizationPropertyAndRepositoryName.coder.parse(json: json))
                }
                if json.isObject && GitHub.has(json, ["organization_property", "repository_property"]) {
                    return .organizationPropertyAndRepositoryProperty(try GitHub.ActionsPolicyEnterpriseConditions.OrganizationPropertyAndRepositoryProperty.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .organizationNameAndRepositoryName(let value): try GitHub.ActionsPolicyEnterpriseConditions.OrganizationNameAndRepositoryName.coder.json(value)
                case .organizationNameAndRepositoryProperty(let value): try GitHub.ActionsPolicyEnterpriseConditions.OrganizationNameAndRepositoryProperty.coder.json(value)
                case .organizationIdAndRepositoryName(let value): try GitHub.ActionsPolicyEnterpriseConditions.OrganizationIdAndRepositoryName.coder.json(value)
                case .organizationIdAndRepositoryProperty(let value): try GitHub.ActionsPolicyEnterpriseConditions.OrganizationIdAndRepositoryProperty.coder.json(value)
                case .organizationPropertyAndRepositoryName(let value): try GitHub.ActionsPolicyEnterpriseConditions.OrganizationPropertyAndRepositoryName.coder.json(value)
                case .organizationPropertyAndRepositoryProperty(let value): try GitHub.ActionsPolicyEnterpriseConditions.OrganizationPropertyAndRepositoryProperty.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension GitHub.ActionsPolicyEnterpriseConditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrganizationNameAndRepositoryName: Hashable, Sendable, JSON.Coded {
        public var organizationName: GitHub.ActionsPolicyEnterpriseConditions.OrganizationNameAndRepositoryName.OrganizationName
        public var repositoryName: GitHub.ActionsPolicyEnterpriseConditions.OrganizationNameAndRepositoryName.RepositoryName
        public var workflowPath: GitHub.ActionsPolicyEnterpriseConditions.OrganizationNameAndRepositoryName.WorkflowPath?

        public init(
            organizationName: GitHub.ActionsPolicyEnterpriseConditions.OrganizationNameAndRepositoryName.OrganizationName,
            repositoryName: GitHub.ActionsPolicyEnterpriseConditions.OrganizationNameAndRepositoryName.RepositoryName,
            workflowPath: GitHub.ActionsPolicyEnterpriseConditions.OrganizationNameAndRepositoryName.WorkflowPath? = nil
        ) {
            self.organizationName = organizationName
            self.repositoryName = repositoryName
            self.workflowPath = workflowPath
        }
    }
}

extension GitHub.ActionsPolicyEnterpriseConditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrganizationNameAndRepositoryProperty: Hashable, Sendable, JSON.Coded {
        public var organizationName: GitHub.ActionsPolicyEnterpriseConditions.OrganizationNameAndRepositoryProperty.OrganizationName
        public var repositoryProperty: GitHub.ActionsPolicyEnterpriseConditions.OrganizationNameAndRepositoryProperty.RepositoryProperty
        public var workflowPath: GitHub.ActionsPolicyEnterpriseConditions.OrganizationNameAndRepositoryProperty.WorkflowPath?

        public init(
            organizationName: GitHub.ActionsPolicyEnterpriseConditions.OrganizationNameAndRepositoryProperty.OrganizationName,
            repositoryProperty: GitHub.ActionsPolicyEnterpriseConditions.OrganizationNameAndRepositoryProperty.RepositoryProperty,
            workflowPath: GitHub.ActionsPolicyEnterpriseConditions.OrganizationNameAndRepositoryProperty.WorkflowPath? = nil
        ) {
            self.organizationName = organizationName
            self.repositoryProperty = repositoryProperty
            self.workflowPath = workflowPath
        }
    }
}

extension GitHub.ActionsPolicyEnterpriseConditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrganizationIdAndRepositoryName: Hashable, Sendable, JSON.Coded {
        public var organizationId: GitHub.ActionsPolicyEnterpriseConditions.OrganizationIdAndRepositoryName.OrganizationId
        public var repositoryName: GitHub.ActionsPolicyEnterpriseConditions.OrganizationIdAndRepositoryName.RepositoryName
        public var workflowPath: GitHub.ActionsPolicyEnterpriseConditions.OrganizationIdAndRepositoryName.WorkflowPath?

        public init(
            organizationId: GitHub.ActionsPolicyEnterpriseConditions.OrganizationIdAndRepositoryName.OrganizationId,
            repositoryName: GitHub.ActionsPolicyEnterpriseConditions.OrganizationIdAndRepositoryName.RepositoryName,
            workflowPath: GitHub.ActionsPolicyEnterpriseConditions.OrganizationIdAndRepositoryName.WorkflowPath? = nil
        ) {
            self.organizationId = organizationId
            self.repositoryName = repositoryName
            self.workflowPath = workflowPath
        }
    }
}

extension GitHub.ActionsPolicyEnterpriseConditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrganizationIdAndRepositoryProperty: Hashable, Sendable, JSON.Coded {
        public var organizationId: GitHub.ActionsPolicyEnterpriseConditions.OrganizationIdAndRepositoryProperty.OrganizationId
        public var repositoryProperty: GitHub.ActionsPolicyEnterpriseConditions.OrganizationIdAndRepositoryProperty.RepositoryProperty
        public var workflowPath: GitHub.ActionsPolicyEnterpriseConditions.OrganizationIdAndRepositoryProperty.WorkflowPath?

        public init(
            organizationId: GitHub.ActionsPolicyEnterpriseConditions.OrganizationIdAndRepositoryProperty.OrganizationId,
            repositoryProperty: GitHub.ActionsPolicyEnterpriseConditions.OrganizationIdAndRepositoryProperty.RepositoryProperty,
            workflowPath: GitHub.ActionsPolicyEnterpriseConditions.OrganizationIdAndRepositoryProperty.WorkflowPath? = nil
        ) {
            self.organizationId = organizationId
            self.repositoryProperty = repositoryProperty
            self.workflowPath = workflowPath
        }
    }
}

extension GitHub.ActionsPolicyEnterpriseConditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrganizationPropertyAndRepositoryName: Hashable, Sendable, JSON.Coded {
        public var organizationProperty: GitHub.ActionsPolicyEnterpriseConditions.OrganizationPropertyAndRepositoryName.OrganizationProperty
        public var repositoryName: GitHub.ActionsPolicyEnterpriseConditions.OrganizationPropertyAndRepositoryName.RepositoryName
        public var workflowPath: GitHub.ActionsPolicyEnterpriseConditions.OrganizationPropertyAndRepositoryName.WorkflowPath?

        public init(
            organizationProperty: GitHub.ActionsPolicyEnterpriseConditions.OrganizationPropertyAndRepositoryName.OrganizationProperty,
            repositoryName: GitHub.ActionsPolicyEnterpriseConditions.OrganizationPropertyAndRepositoryName.RepositoryName,
            workflowPath: GitHub.ActionsPolicyEnterpriseConditions.OrganizationPropertyAndRepositoryName.WorkflowPath? = nil
        ) {
            self.organizationProperty = organizationProperty
            self.repositoryName = repositoryName
            self.workflowPath = workflowPath
        }
    }
}

extension GitHub.ActionsPolicyEnterpriseConditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrganizationPropertyAndRepositoryProperty: Hashable, Sendable, JSON.Coded {
        public var organizationProperty: GitHub.ActionsPolicyEnterpriseConditions.OrganizationPropertyAndRepositoryProperty.OrganizationProperty
        public var repositoryProperty: GitHub.ActionsPolicyEnterpriseConditions.OrganizationPropertyAndRepositoryProperty.RepositoryProperty
        public var workflowPath: GitHub.ActionsPolicyEnterpriseConditions.OrganizationPropertyAndRepositoryProperty.WorkflowPath?

        public init(
            organizationProperty: GitHub.ActionsPolicyEnterpriseConditions.OrganizationPropertyAndRepositoryProperty.OrganizationProperty,
            repositoryProperty: GitHub.ActionsPolicyEnterpriseConditions.OrganizationPropertyAndRepositoryProperty.RepositoryProperty,
            workflowPath: GitHub.ActionsPolicyEnterpriseConditions.OrganizationPropertyAndRepositoryProperty.WorkflowPath? = nil
        ) {
            self.organizationProperty = organizationProperty
            self.repositoryProperty = repositoryProperty
            self.workflowPath = workflowPath
        }
    }
}
