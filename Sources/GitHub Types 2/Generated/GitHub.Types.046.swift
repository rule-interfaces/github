public import GitHub
public import GitHub_Types_1
public import JSON
public import JSON_Macros

extension GitHub {
    public enum OrgRulesetConditions: Hashable, Sendable, JSON.Coded {
        indirect case repositoryNameAndRefName(GitHub.OrgRulesetConditions.RepositoryNameAndRefName)
        indirect case repositoryIdAndRefName(GitHub.OrgRulesetConditions.RepositoryIdAndRefName)
        indirect case repositoryPropertyAndRefName(GitHub.OrgRulesetConditions.RepositoryPropertyAndRefName)
        case other(JSON)
    }
}

extension GitHub.OrgRulesetConditions.RepositoryNameAndRefName {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RefName: Hashable, Sendable, JSON.Coded {
        public var include: [Swift.String]?
        public var exclude: [Swift.String]?

        public init(include: [Swift.String]? = nil, exclude: [Swift.String]? = nil) {
            self.include = include
            self.exclude = exclude
        }
    }
}

extension GitHub.OrgRulesetConditions.RepositoryNameAndRefName {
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

extension GitHub.OrgRulesetConditions.RepositoryIdAndRefName {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RefName: Hashable, Sendable, JSON.Coded {
        public var include: [Swift.String]?
        public var exclude: [Swift.String]?

        public init(include: [Swift.String]? = nil, exclude: [Swift.String]? = nil) {
            self.include = include
            self.exclude = exclude
        }
    }
}

extension GitHub.OrgRulesetConditions.RepositoryIdAndRefName {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RepositoryId: Hashable, Sendable, JSON.Coded {
        public var repositoryIds: [Int64]?

        public init(repositoryIds: [Int64]? = nil) {
            self.repositoryIds = repositoryIds
        }
    }
}

extension GitHub.OrgRulesetConditions.RepositoryPropertyAndRefName {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RefName: Hashable, Sendable, JSON.Coded {
        public var include: [Swift.String]?
        public var exclude: [Swift.String]?

        public init(include: [Swift.String]? = nil, exclude: [Swift.String]? = nil) {
            self.include = include
            self.exclude = exclude
        }
    }
}

extension GitHub.OrgRulesetConditions.RepositoryPropertyAndRefName {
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

extension GitHub.OrgRulesetConditions {
    public static var coder: GitHub.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && GitHub.has(json, ["repository_name"]) { return .repositoryNameAndRefName(try GitHub.OrgRulesetConditions.RepositoryNameAndRefName.coder.parse(json: json)) }
                if json.isObject && GitHub.has(json, ["repository_id"]) { return .repositoryIdAndRefName(try GitHub.OrgRulesetConditions.RepositoryIdAndRefName.coder.parse(json: json)) }
                if json.isObject && GitHub.has(json, ["repository_property"]) {
                    return .repositoryPropertyAndRefName(try GitHub.OrgRulesetConditions.RepositoryPropertyAndRefName.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .repositoryNameAndRefName(let value): try GitHub.OrgRulesetConditions.RepositoryNameAndRefName.coder.json(value)
                case .repositoryIdAndRefName(let value): try GitHub.OrgRulesetConditions.RepositoryIdAndRefName.coder.json(value)
                case .repositoryPropertyAndRefName(let value): try GitHub.OrgRulesetConditions.RepositoryPropertyAndRefName.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension GitHub.OrgRulesetConditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RepositoryNameAndRefName: Hashable, Sendable, JSON.Coded {
        public var repositoryName: GitHub.OrgRulesetConditions.RepositoryNameAndRefName.RepositoryName
        public var refName: GitHub.OrgRulesetConditions.RepositoryNameAndRefName.RefName?

        public init(repositoryName: GitHub.OrgRulesetConditions.RepositoryNameAndRefName.RepositoryName, refName: GitHub.OrgRulesetConditions.RepositoryNameAndRefName.RefName? = nil) {
            self.repositoryName = repositoryName
            self.refName = refName
        }
    }
}

extension GitHub.OrgRulesetConditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RepositoryIdAndRefName: Hashable, Sendable, JSON.Coded {
        public var repositoryId: GitHub.OrgRulesetConditions.RepositoryIdAndRefName.RepositoryId
        public var refName: GitHub.OrgRulesetConditions.RepositoryIdAndRefName.RefName?

        public init(repositoryId: GitHub.OrgRulesetConditions.RepositoryIdAndRefName.RepositoryId, refName: GitHub.OrgRulesetConditions.RepositoryIdAndRefName.RefName? = nil) {
            self.repositoryId = repositoryId
            self.refName = refName
        }
    }
}

extension GitHub.OrgRulesetConditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RepositoryPropertyAndRefName: Hashable, Sendable, JSON.Coded {
        public var repositoryProperty: GitHub.OrgRulesetConditions.RepositoryPropertyAndRefName.RepositoryProperty
        public var refName: GitHub.OrgRulesetConditions.RepositoryPropertyAndRefName.RefName?

        public init(repositoryProperty: GitHub.OrgRulesetConditions.RepositoryPropertyAndRefName.RepositoryProperty, refName: GitHub.OrgRulesetConditions.RepositoryPropertyAndRefName.RefName? = nil) {
            self.repositoryProperty = repositoryProperty
            self.refName = refName
        }
    }
}
