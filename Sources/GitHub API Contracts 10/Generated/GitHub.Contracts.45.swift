import Coder_Macros
public import Form
public import Form_Macros
public import GitHub
public import GitHub_Types
public import GitHub_Types_1
public import GitHub_Types_2
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension GitHubContracts10.Users.ProjectsV2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Fields: Fields.Interface, Sendable {
        public protocol Interface {
            func list(
                username: Swift.String,
                projectNumber: Int64,
                _ query: GitHubContracts10.Users.ProjectsV2.Fields.Request.ListQuery
            ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts10.Users.ProjectsV2.Fields.Reply.ListHeaders, [GitHub.ProjectsV2Field]>
            func create(username: Swift.String, projectNumber: Int64, _ request: GitHubContracts10.Users.ProjectsV2.Fields.Request.CreateBody) async throws(GitHub.Failure) -> GitHub.ProjectsV2Field
            func get(
                username: Swift.String,
                projectNumber: Int64,
                fieldId: Int64
            ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts10.Users.ProjectsV2.Fields.Reply.GetHeaders, GitHub.ProjectsV2Field>
        }
    }
}

extension GitHubContracts10.Users.ProjectsV2.Fields: HTTP.Interface {}

extension GitHubContracts10.Users.ProjectsV2.Fields.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "users"
        \.username
        "projectsV2"
        \.projectNumber
        "fields"
        HTTP.Query.form(GitHubContracts10.Users.ProjectsV2.Fields.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, GitHubContracts10.Users.ProjectsV2.Fields.Reply.ListHeaders>, HTTP.Reply.JSON<[GitHub.ProjectsV2Field].Codec>>,
            GitHub.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(GitHubContracts10.Users.ProjectsV2.Fields.Reply.ListHeaders.self), HTTP.Reply.JSON([GitHub.ProjectsV2Field].coder)), or: GitHub.Failure.refusal)
    }
}

extension GitHubContracts10.Users.ProjectsV2.Fields.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "users"
        \.username
        "projectsV2"
        \.projectNumber
        "fields"
        HTTP.Body.json(GitHubContracts10.Users.ProjectsV2.Fields.Request.CreateBody.self)
    }
}

extension GitHubContracts10.Users.ProjectsV2.Fields.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "users"
        \.username
        "projectsV2"
        \.projectNumber
        "fields"
        \.fieldId
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, GitHubContracts10.Users.ProjectsV2.Fields.Reply.GetHeaders>, HTTP.Reply.JSON<GitHub.ProjectsV2Field.Codec>>,
            GitHub.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(GitHubContracts10.Users.ProjectsV2.Fields.Reply.GetHeaders.self), HTTP.Reply.JSON(GitHub.ProjectsV2Field.coder)), or: GitHub.Failure.refusal)
    }
}

extension GitHubContracts10.Users.ProjectsV2.Fields {
    public enum Request {}
}

extension GitHubContracts10.Users.ProjectsV2.Fields.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var perPage: Int64?
        public var before: Swift.String?
        public var after: Swift.String?

        public init(perPage: Int64? = nil, before: Swift.String? = nil, after: Swift.String? = nil) {
            self.perPage = perPage
            self.before = before
            self.after = after
        }
    }
}

extension GitHubContracts10.Users.ProjectsV2.Fields.Request {
    public enum CreateBody: Hashable, Sendable, JSON.Coded {
        indirect case object(GitHubContracts10.Users.ProjectsV2.Fields.Request.CreateBody.Object)
        indirect case singleSelect(GitHubContracts10.Users.ProjectsV2.Fields.Request.CreateBody.SingleSelect)
        indirect case iteration(GitHubContracts10.Users.ProjectsV2.Fields.Request.CreateBody.Iteration)
        case other(JSON)
    }
}

extension GitHubContracts10.Users.ProjectsV2.Fields {
    public enum Reply {}
}

extension GitHubContracts10.Users.ProjectsV2.Fields.Reply {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}

extension GitHubContracts10.Users.ProjectsV2.Fields.Reply {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}

extension GitHubContracts10.Users.ProjectsV2.Fields.Reply.ListHeaders {
    public static var names: [Swift.String] { ["Link"] }
    public static var lists: [Swift.String] { [] }
    public static var prefixes: [Swift.String] { [] }

    public init(values: Values, prefixed: [Swift.String: [Swift.String: Swift.String]]) {
        self.init(link: values.link)
    }

    public var values: Values { .init(link: link) }

    public var prefixed: [Swift.String: [Swift.String: Swift.String]] { [:] }
}

extension GitHubContracts10.Users.ProjectsV2.Fields.Reply.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Link")
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}

extension GitHubContracts10.Users.ProjectsV2.Fields.Request.CreateBody.Object.DataType {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "text": .text
            case "number": .number
            case "date": .date
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .text: "text"
        case .number: "number"
        case .date: "date"
        case .other(let value): value
        }
    }
}

extension GitHubContracts10.Users.ProjectsV2.Fields.Request.CreateBody.Object {
    public enum DataType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case text
        case number
        case date
        case other(Swift.String)
    }
}

extension GitHubContracts10.Users.ProjectsV2.Fields.Request.CreateBody.SingleSelect.DataType {
    public var description: Swift.String { rawValue }
}

extension GitHubContracts10.Users.ProjectsV2.Fields.Request.CreateBody.SingleSelect {
    public enum DataType: Swift.String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case singleSelect = "single_select"
    }
}

extension GitHubContracts10.Users.ProjectsV2.Fields.Request.CreateBody.Iteration.DataType {
    public var description: Swift.String { rawValue }
}

extension GitHubContracts10.Users.ProjectsV2.Fields.Request.CreateBody.Iteration {
    public enum DataType: Swift.String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case iteration
    }
}

extension GitHubContracts10.Users.ProjectsV2.Fields.Request.CreateBody {
    public static var coder: GitHub.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["data_type"] == .string("single_select") {
                    return .singleSelect(try GitHubContracts10.Users.ProjectsV2.Fields.Request.CreateBody.SingleSelect.coder.parse(json: json))
                }
                if json.isObject && json["data_type"] == .string("iteration") { return .iteration(try GitHubContracts10.Users.ProjectsV2.Fields.Request.CreateBody.Iteration.coder.parse(json: json)) }
                if json.isObject && GitHub.has(json, ["name", "data_type"]) { return .object(try GitHubContracts10.Users.ProjectsV2.Fields.Request.CreateBody.Object.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try GitHubContracts10.Users.ProjectsV2.Fields.Request.CreateBody.Object.coder.json(value)
                case .singleSelect(let value): try GitHubContracts10.Users.ProjectsV2.Fields.Request.CreateBody.SingleSelect.coder.json(value)
                case .iteration(let value): try GitHubContracts10.Users.ProjectsV2.Fields.Request.CreateBody.Iteration.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension GitHubContracts10.Users.ProjectsV2.Fields.Request.CreateBody {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var name: Swift.String
        public var dataType: GitHubContracts10.Users.ProjectsV2.Fields.Request.CreateBody.Object.DataType

        public init(name: Swift.String, dataType: GitHubContracts10.Users.ProjectsV2.Fields.Request.CreateBody.Object.DataType) {
            self.name = name
            self.dataType = dataType
        }
    }
}

extension GitHubContracts10.Users.ProjectsV2.Fields.Request.CreateBody {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SingleSelect: Hashable, Sendable, JSON.Coded {
        public var name: Swift.String
        public let dataType: GitHubContracts10.Users.ProjectsV2.Fields.Request.CreateBody.SingleSelect.DataType
        public var singleSelectOptions: [GitHub.ProjectsV2FieldSingleSelectOption]

        public init(name: Swift.String, singleSelectOptions: [GitHub.ProjectsV2FieldSingleSelectOption]) {
            self.name = name
            self.singleSelectOptions = singleSelectOptions
            self.dataType = .singleSelect
        }

        private init(
            name: Swift.String,
            dataType: GitHubContracts10.Users.ProjectsV2.Fields.Request.CreateBody.SingleSelect.DataType,
            singleSelectOptions: [GitHub.ProjectsV2FieldSingleSelectOption]
        ) {
            self.name = name
            self.dataType = dataType
            self.singleSelectOptions = singleSelectOptions
        }
    }
}

extension GitHubContracts10.Users.ProjectsV2.Fields.Request.CreateBody {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Iteration: Hashable, Sendable, JSON.Coded {
        public var name: Swift.String
        public let dataType: GitHubContracts10.Users.ProjectsV2.Fields.Request.CreateBody.Iteration.DataType
        public var iterationConfiguration: GitHub.ProjectsV2FieldIterationConfiguration

        public init(name: Swift.String, iterationConfiguration: GitHub.ProjectsV2FieldIterationConfiguration) {
            self.name = name
            self.iterationConfiguration = iterationConfiguration
            self.dataType = .iteration
        }

        private init(
            name: Swift.String,
            dataType: GitHubContracts10.Users.ProjectsV2.Fields.Request.CreateBody.Iteration.DataType,
            iterationConfiguration: GitHub.ProjectsV2FieldIterationConfiguration
        ) {
            self.name = name
            self.dataType = dataType
            self.iterationConfiguration = iterationConfiguration
        }
    }
}

extension GitHubContracts10.Users.ProjectsV2.Fields.Reply.GetHeaders {
    public static var names: [Swift.String] { ["Link"] }
    public static var lists: [Swift.String] { [] }
    public static var prefixes: [Swift.String] { [] }

    public init(values: Values, prefixed: [Swift.String: [Swift.String: Swift.String]]) {
        self.init(link: values.link)
    }

    public var values: Values { .init(link: link) }

    public var prefixed: [Swift.String: [Swift.String: Swift.String]] { [:] }
}

extension GitHubContracts10.Users.ProjectsV2.Fields.Reply.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Link")
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}
