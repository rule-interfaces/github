public import GitHub
public import GitHub_Types
public import GitHub_Types_1
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension GitHubContracts3.Orgs.Properties {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Schema: Schema.Interface, Sendable {
        public protocol Interface {
            func list(org: Swift.String) async throws(GitHub.Failure) -> [GitHub.CustomProperty]
            func update(org: Swift.String, _ request: GitHubContracts3.Orgs.Properties.Schema.Request.Update) async throws(GitHub.Failure) -> [GitHub.CustomProperty]
            func get(org: Swift.String, customPropertyName: Swift.String) async throws(GitHub.Failure) -> GitHub.CustomProperty
            func replace(org: Swift.String, customPropertyName: Swift.String, _ request: GitHubContracts3.Orgs.Properties.Schema.Request.Replace) async throws(GitHub.Failure) -> GitHub.CustomProperty
            func delete(org: Swift.String, customPropertyName: Swift.String) async throws(GitHub.Failure)
        }
    }
}

extension GitHubContracts3.Orgs.Properties.Schema: HTTP.Interface {}

extension GitHubContracts3.Orgs.Properties.Schema.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "orgs"
        \.org
        "properties/schema"
    }
}

extension GitHubContracts3.Orgs.Properties.Schema.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "orgs"
        \.org
        "properties/schema"
        HTTP.Body.json(GitHubContracts3.Orgs.Properties.Schema.Request.Update.self)
    }
}

extension GitHubContracts3.Orgs.Properties.Schema.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "orgs"
        \.org
        "properties/schema"
        \.customPropertyName
    }
}

extension GitHubContracts3.Orgs.Properties.Schema.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "orgs"
        \.org
        "properties/schema"
        \.customPropertyName
        HTTP.Body.json(GitHubContracts3.Orgs.Properties.Schema.Request.Replace.self)
    }
}

extension GitHubContracts3.Orgs.Properties.Schema.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "orgs"
        \.org
        "properties/schema"
        \.customPropertyName
    }
}

extension GitHubContracts3.Orgs.Properties.Schema {
    public enum Request {}
}

extension GitHubContracts3.Orgs.Properties.Schema.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var properties: [GitHub.CustomPropertyBatchItemPayload]

        public init(properties: [GitHub.CustomPropertyBatchItemPayload]) {
            self.properties = properties
        }
    }
}

extension GitHubContracts3.Orgs.Properties.Schema.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var valueType: GitHubContracts3.Orgs.Properties.Schema.Request.Replace.ValueType
        public var required: Bool?
        public var defaultValue: GitHubContracts3.Orgs.Properties.Schema.Request.Replace.DefaultValue?
        public var description: Swift.String?
        public var allowedValues: [Swift.String]?
        public var valuesEditableBy: GitHubContracts3.Orgs.Properties.Schema.Request.Replace.ValuesEditableBy?
        public var regex: Swift.String?
        public var requireExplicitValues: Bool?

        public init(
            valueType: GitHubContracts3.Orgs.Properties.Schema.Request.Replace.ValueType,
            required: Bool? = nil,
            defaultValue: GitHubContracts3.Orgs.Properties.Schema.Request.Replace.DefaultValue? = nil,
            description: Swift.String? = nil,
            allowedValues: [Swift.String]? = nil,
            valuesEditableBy: GitHubContracts3.Orgs.Properties.Schema.Request.Replace.ValuesEditableBy? = nil,
            regex: Swift.String? = nil,
            requireExplicitValues: Bool? = nil
        ) {
            self.valueType = valueType
            self.required = required
            self.defaultValue = defaultValue
            self.description = description
            self.allowedValues = allowedValues
            self.valuesEditableBy = valuesEditableBy
            self.regex = regex
            self.requireExplicitValues = requireExplicitValues
        }
    }
}

extension GitHubContracts3.Orgs.Properties.Schema.Request.Replace.ValueType {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "string": .string
            case "single_select": .singleSelect
            case "multi_select": .multiSelect
            case "true_false": .trueFalse
            case "url": .url
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .string: "string"
        case .singleSelect: "single_select"
        case .multiSelect: "multi_select"
        case .trueFalse: "true_false"
        case .url: "url"
        case .other(let value): value
        }
    }
}

extension GitHubContracts3.Orgs.Properties.Schema.Request.Replace.DefaultValue {
    public static var coder: GitHub.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try Swift.String.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(Swift.String.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try Swift.String.coder.json(value)
                case .list(let value): try JSON.Array(Swift.String.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension GitHubContracts3.Orgs.Properties.Schema.Request.Replace.ValuesEditableBy {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "org_actors": .orgActors
            case "org_and_repo_actors": .orgAndRepoActors
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .orgActors: "org_actors"
        case .orgAndRepoActors: "org_and_repo_actors"
        case .other(let value): value
        }
    }
}

extension GitHubContracts3.Orgs.Properties.Schema.Request.Replace {
    public enum ValueType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case string
        case singleSelect
        case multiSelect
        case trueFalse
        case url
        case other(Swift.String)
    }
}

extension GitHubContracts3.Orgs.Properties.Schema.Request.Replace {
    public enum DefaultValue: Hashable, Sendable, JSON.Coded {
        indirect case text(Swift.String)
        indirect case list([Swift.String])
        case other(JSON)
    }
}

extension GitHubContracts3.Orgs.Properties.Schema.Request.Replace {
    public enum ValuesEditableBy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case orgActors
        case orgAndRepoActors
        case other(Swift.String)
    }
}
