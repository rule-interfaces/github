public import Coder
public import GitHub
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomProperty: Hashable, Sendable, JSON.Coded {
        public var propertyName: Swift.String
        public var valueType: GitHub.CustomProperty.ValueType
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var sourceType: GitHub.CustomProperty.SourceType?
        public var required: Bool?
        public var defaultValue: GitHub.CustomProperty.DefaultValue?
        public var description: Swift.String?
        public var allowedValues: [Swift.String]?
        public var valuesEditableBy: GitHub.CustomProperty.ValuesEditableBy?
        public var regex: Swift.String?
        public var requireExplicitValues: Bool?

        public init(
            propertyName: Swift.String,
            valueType: GitHub.CustomProperty.ValueType,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            sourceType: GitHub.CustomProperty.SourceType? = nil,
            required: Bool? = nil,
            defaultValue: GitHub.CustomProperty.DefaultValue? = nil,
            description: Swift.String? = nil,
            allowedValues: [Swift.String]? = nil,
            valuesEditableBy: GitHub.CustomProperty.ValuesEditableBy? = nil,
            regex: Swift.String? = nil,
            requireExplicitValues: Bool? = nil
        ) {
            self.propertyName = propertyName
            self.valueType = valueType
            self.url = url
            self.sourceType = sourceType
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

extension GitHub.CustomProperty.SourceType {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "organization": .organization
            case "enterprise": .enterprise
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .organization: "organization"
        case .enterprise: "enterprise"
        case .other(let value): value
        }
    }
}

extension GitHub.CustomProperty.ValueType {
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

extension GitHub.CustomProperty.DefaultValue {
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

extension GitHub.CustomProperty.ValuesEditableBy {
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

extension GitHub.CustomProperty {
    public enum SourceType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case organization
        case enterprise
        case other(Swift.String)
    }
}

extension GitHub.CustomProperty {
    public enum ValueType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case string
        case singleSelect
        case multiSelect
        case trueFalse
        case url
        case other(Swift.String)
    }
}

extension GitHub.CustomProperty {
    public enum DefaultValue: Hashable, Sendable, JSON.Coded {
        indirect case text(Swift.String)
        indirect case list([Swift.String])
        case other(JSON)
    }
}

extension GitHub.CustomProperty {
    public enum ValuesEditableBy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case orgActors
        case orgAndRepoActors
        case other(Swift.String)
    }
}
