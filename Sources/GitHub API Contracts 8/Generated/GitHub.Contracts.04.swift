import Coder_Macros
public import GitHub
public import GitHub_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension GitHubContracts8.Agents.Repos.Automations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AvailableTriggers: AvailableTriggers.Interface, Sendable {
        public protocol Interface {
            func list(owner: Swift.String, repo: Swift.String) async throws(GitHub.Failure) -> [GitHubContracts8.Agents.Repos.Automations.AvailableTriggers.Reply.List]
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.AvailableTriggers: HTTP.Interface {}

extension GitHubContracts8.Agents.Repos.Automations.AvailableTriggers.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "agents/repos"
        \.owner
        \.repo
        "automations/available-triggers"
    }
}

extension GitHubContracts8.Agents.Repos.Automations.AvailableTriggers {
    public enum Reply {}
}

extension GitHubContracts8.Agents.Repos.Automations.AvailableTriggers.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var id: Swift.String
        public var title: Swift.String
        public var description: Swift.String
        public var fields: [GitHubContracts8.Agents.Repos.Automations.AvailableTriggers.Reply.List.Fields]

        public init(id: Swift.String, title: Swift.String, description: Swift.String, fields: [GitHubContracts8.Agents.Repos.Automations.AvailableTriggers.Reply.List.Fields]) {
            self.id = id
            self.title = title
            self.description = description
            self.fields = fields
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.AvailableTriggers.Reply.List.Fields.Schema.String.TypeValue {
    public var description: Swift.String { rawValue }
}

extension GitHubContracts8.Agents.Repos.Automations.AvailableTriggers.Reply.List.Fields.Schema.String {
    public enum TypeValue: Swift.String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case string
    }
}

extension GitHubContracts8.Agents.Repos.Automations.AvailableTriggers.Reply.List.Fields.Schema.Array.TypeValue {
    public var description: Swift.String { rawValue }
}

extension GitHubContracts8.Agents.Repos.Automations.AvailableTriggers.Reply.List.Fields.Schema.Array.Items.TypeValue {
    public var description: Swift.String { rawValue }
}

extension GitHubContracts8.Agents.Repos.Automations.AvailableTriggers.Reply.List.Fields.Schema.Array.Items {
    public enum TypeValue: Swift.String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case string
    }
}

extension GitHubContracts8.Agents.Repos.Automations.AvailableTriggers.Reply.List.Fields.Schema.Array {
    public enum TypeValue: Swift.String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case array
    }
}

extension GitHubContracts8.Agents.Repos.Automations.AvailableTriggers.Reply.List.Fields.Schema.Array {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Items: Hashable, Sendable, JSON.Coded {
        public let type: GitHubContracts8.Agents.Repos.Automations.AvailableTriggers.Reply.List.Fields.Schema.Array.Items.TypeValue
        public var `enum`: [Swift.String]?
        @Named("minLength")
        public var minLength: Int64?

        public init(enum: [Swift.String]? = nil, minLength: Int64? = nil) {
            self.`enum` = `enum`
            self.minLength = minLength
            self.type = .string
        }

        private init(type: GitHubContracts8.Agents.Repos.Automations.AvailableTriggers.Reply.List.Fields.Schema.Array.Items.TypeValue, enum: [Swift.String]?, minLength: Int64?) {
            self.type = type
            self.`enum` = `enum`
            self.minLength = minLength
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.AvailableTriggers.Reply.List.Fields.Schema.Integer.TypeValue {
    public var description: Swift.String { rawValue }
}

extension GitHubContracts8.Agents.Repos.Automations.AvailableTriggers.Reply.List.Fields.Schema.Integer {
    public enum TypeValue: Swift.String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case integer
    }
}

extension GitHubContracts8.Agents.Repos.Automations.AvailableTriggers.Reply.List.Fields.Schema {
    public static var coder: GitHub.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("array") {
                    return .array(try GitHubContracts8.Agents.Repos.Automations.AvailableTriggers.Reply.List.Fields.Schema.Array.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("string") {
                    return .string(try GitHubContracts8.Agents.Repos.Automations.AvailableTriggers.Reply.List.Fields.Schema.String.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("integer") {
                    return .integer(try GitHubContracts8.Agents.Repos.Automations.AvailableTriggers.Reply.List.Fields.Schema.Integer.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .string(let value): try GitHubContracts8.Agents.Repos.Automations.AvailableTriggers.Reply.List.Fields.Schema.String.coder.json(value)
                case .array(let value): try GitHubContracts8.Agents.Repos.Automations.AvailableTriggers.Reply.List.Fields.Schema.Array.coder.json(value)
                case .integer(let value): try GitHubContracts8.Agents.Repos.Automations.AvailableTriggers.Reply.List.Fields.Schema.Integer.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension GitHubContracts8.Agents.Repos.Automations.AvailableTriggers.Reply.List.Fields.Schema {
    @Coded(keys: .snake, nulls: .omitted)
    public struct String: Hashable, Sendable, JSON.Coded {
        public let type: GitHubContracts8.Agents.Repos.Automations.AvailableTriggers.Reply.List.Fields.Schema.String.TypeValue
        public var `enum`: [Swift.String]?
        @Named("minLength")
        public var minLength: Int64?

        public init(enum: [Swift.String]? = nil, minLength: Int64? = nil) {
            self.`enum` = `enum`
            self.minLength = minLength
            self.type = .string
        }

        private init(type: GitHubContracts8.Agents.Repos.Automations.AvailableTriggers.Reply.List.Fields.Schema.String.TypeValue, enum: [Swift.String]?, minLength: Int64?) {
            self.type = type
            self.`enum` = `enum`
            self.minLength = minLength
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.AvailableTriggers.Reply.List.Fields.Schema {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Array: Hashable, Sendable, JSON.Coded {
        public let type: GitHubContracts8.Agents.Repos.Automations.AvailableTriggers.Reply.List.Fields.Schema.Array.TypeValue
        public var items: GitHubContracts8.Agents.Repos.Automations.AvailableTriggers.Reply.List.Fields.Schema.Array.Items
        @Named("minItems")
        public var minItems: Int64?
        @Named("maxItems")
        public var maxItems: Int64?
        @Named("uniqueItems")
        public var uniqueItems: Bool?

        public init(items: GitHubContracts8.Agents.Repos.Automations.AvailableTriggers.Reply.List.Fields.Schema.Array.Items, minItems: Int64? = nil, maxItems: Int64? = nil, uniqueItems: Bool? = nil) {
            self.items = items
            self.minItems = minItems
            self.maxItems = maxItems
            self.uniqueItems = uniqueItems
            self.type = .array
        }

        private init(
            type: GitHubContracts8.Agents.Repos.Automations.AvailableTriggers.Reply.List.Fields.Schema.Array.TypeValue,
            items: GitHubContracts8.Agents.Repos.Automations.AvailableTriggers.Reply.List.Fields.Schema.Array.Items,
            minItems: Int64?,
            maxItems: Int64?,
            uniqueItems: Bool?
        ) {
            self.type = type
            self.items = items
            self.minItems = minItems
            self.maxItems = maxItems
            self.uniqueItems = uniqueItems
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.AvailableTriggers.Reply.List.Fields.Schema {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Integer: Hashable, Sendable, JSON.Coded {
        public let type: GitHubContracts8.Agents.Repos.Automations.AvailableTriggers.Reply.List.Fields.Schema.Integer.TypeValue
        public var `enum`: [Int64]?
        public var minimum: Int64?
        public var maximum: Int64?

        public init(enum: [Int64]? = nil, minimum: Int64? = nil, maximum: Int64? = nil) {
            self.`enum` = `enum`
            self.minimum = minimum
            self.maximum = maximum
            self.type = .integer
        }

        private init(type: GitHubContracts8.Agents.Repos.Automations.AvailableTriggers.Reply.List.Fields.Schema.Integer.TypeValue, enum: [Int64]?, minimum: Int64?, maximum: Int64?) {
            self.type = type
            self.`enum` = `enum`
            self.minimum = minimum
            self.maximum = maximum
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.AvailableTriggers.Reply.List.Fields {
    public enum Schema: Hashable, Sendable, JSON.Coded {
        indirect case string(GitHubContracts8.Agents.Repos.Automations.AvailableTriggers.Reply.List.Fields.Schema.String)
        indirect case array(GitHubContracts8.Agents.Repos.Automations.AvailableTriggers.Reply.List.Fields.Schema.Array)
        indirect case integer(GitHubContracts8.Agents.Repos.Automations.AvailableTriggers.Reply.List.Fields.Schema.Integer)
        case other(JSON)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.AvailableTriggers.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Fields: Hashable, Sendable, JSON.Coded {
        public var id: Swift.String
        public var label: Swift.String
        public var required: Bool
        public var schema: GitHubContracts8.Agents.Repos.Automations.AvailableTriggers.Reply.List.Fields.Schema
        public var description: Swift.String?

        public init(
            id: Swift.String,
            label: Swift.String,
            required: Bool,
            schema: GitHubContracts8.Agents.Repos.Automations.AvailableTriggers.Reply.List.Fields.Schema,
            description: Swift.String? = nil
        ) {
            self.id = id
            self.label = label
            self.required = required
            self.schema = schema
            self.description = description
        }
    }
}
