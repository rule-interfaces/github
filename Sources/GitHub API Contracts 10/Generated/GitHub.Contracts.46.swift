import Coder_Macros
public import Form
public import Form_Macros
public import GitHub
public import GitHub_Types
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
    public struct Items: Items.Interface, Sendable {
        public protocol Interface {
            func list(
                username: Swift.String,
                projectNumber: Int64,
                _ query: GitHubContracts10.Users.ProjectsV2.Items.Request.ListQuery
            ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts10.Users.ProjectsV2.Items.Reply.ListHeaders, [GitHub.ProjectsV2ItemWithContent]>
            func create(username: Swift.String, projectNumber: Int64, _ request: GitHubContracts10.Users.ProjectsV2.Items.Request.Create) async throws(GitHub.Failure) -> GitHub.ProjectsV2ItemSimple
            func get(
                username: Swift.String,
                projectNumber: Int64,
                itemId: Int64,
                _ query: GitHubContracts10.Users.ProjectsV2.Items.Request.GetQuery
            ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts10.Users.ProjectsV2.Items.Reply.GetHeaders, GitHub.ProjectsV2ItemWithContent>
            func update(
                username: Swift.String,
                projectNumber: Int64,
                itemId: Int64,
                _ request: GitHubContracts10.Users.ProjectsV2.Items.Request.Update
            ) async throws(GitHub.Failure) -> GitHub.ProjectsV2ItemWithContent
            func delete(username: Swift.String, projectNumber: Int64, itemId: Int64) async throws(GitHub.Failure)
        }
    }
}

extension GitHubContracts10.Users.ProjectsV2.Items: HTTP.Interface {}

extension GitHubContracts10.Users.ProjectsV2.Items.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "users"
        \.username
        "projectsV2"
        \.projectNumber
        "items"
        HTTP.Query.form(GitHubContracts10.Users.ProjectsV2.Items.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, GitHubContracts10.Users.ProjectsV2.Items.Reply.ListHeaders>, HTTP.Reply.JSON<[GitHub.ProjectsV2ItemWithContent].Codec>>,
            GitHub.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(GitHubContracts10.Users.ProjectsV2.Items.Reply.ListHeaders.self), HTTP.Reply.JSON([GitHub.ProjectsV2ItemWithContent].coder)),
            or: GitHub.Failure.refusal
        )
    }
}

extension GitHubContracts10.Users.ProjectsV2.Items.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "users"
        \.username
        "projectsV2"
        \.projectNumber
        "items"
        HTTP.Body.json(GitHubContracts10.Users.ProjectsV2.Items.Request.Create.self)
    }
}

extension GitHubContracts10.Users.ProjectsV2.Items.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "users"
        \.username
        "projectsV2"
        \.projectNumber
        "items"
        \.itemId
        HTTP.Query.form(GitHubContracts10.Users.ProjectsV2.Items.Request.GetQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, GitHubContracts10.Users.ProjectsV2.Items.Reply.GetHeaders>, HTTP.Reply.JSON<GitHub.ProjectsV2ItemWithContent.Codec>>,
            GitHub.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(GitHubContracts10.Users.ProjectsV2.Items.Reply.GetHeaders.self), HTTP.Reply.JSON(GitHub.ProjectsV2ItemWithContent.coder)), or: GitHub.Failure.refusal)
    }
}

extension GitHubContracts10.Users.ProjectsV2.Items.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "users"
        \.username
        "projectsV2"
        \.projectNumber
        "items"
        \.itemId
        HTTP.Body.json(GitHubContracts10.Users.ProjectsV2.Items.Request.Update.self)
    }
}

extension GitHubContracts10.Users.ProjectsV2.Items.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "users"
        \.username
        "projectsV2"
        \.projectNumber
        "items"
        \.itemId
    }
}

extension GitHubContracts10.Users.ProjectsV2.Items {
    public enum Request {}
}

extension GitHubContracts10.Users.ProjectsV2.Items.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var before: Swift.String?
        public var after: Swift.String?
        public var perPage: Int64?
        public var q: Swift.String?
        public var fields: GitHubContracts10.Users.ProjectsV2.Items.Request.ListQuery.FieldsValue?

        public init(
            before: Swift.String? = nil,
            after: Swift.String? = nil,
            perPage: Int64? = nil,
            q: Swift.String? = nil,
            fields: GitHubContracts10.Users.ProjectsV2.Items.Request.ListQuery.FieldsValue? = nil
        ) {
            self.before = before
            self.after = after
            self.perPage = perPage
            self.q = q
            self.fields = fields
        }
    }
}

extension GitHubContracts10.Users.ProjectsV2.Items.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var type: GitHubContracts10.Users.ProjectsV2.Items.Request.Create.TypeValue
        public var id: Int64?
        public var owner: Swift.String?
        public var repo: Swift.String?
        public var number: Int64?

        public init(type: GitHubContracts10.Users.ProjectsV2.Items.Request.Create.TypeValue, id: Int64? = nil, owner: Swift.String? = nil, repo: Swift.String? = nil, number: Int64? = nil) {
            self.type = type
            self.id = id
            self.owner = owner
            self.repo = repo
            self.number = number
        }
    }
}

extension GitHubContracts10.Users.ProjectsV2.Items.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: GitHubContracts10.Users.ProjectsV2.Items.Request.GetQuery.FieldsValue?

        public init(fields: GitHubContracts10.Users.ProjectsV2.Items.Request.GetQuery.FieldsValue? = nil) {
            self.fields = fields
        }
    }
}

extension GitHubContracts10.Users.ProjectsV2.Items.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var fields: [GitHubContracts10.Users.ProjectsV2.Items.Request.Update.Fields]

        public init(fields: [GitHubContracts10.Users.ProjectsV2.Items.Request.Update.Fields]) {
            self.fields = fields
        }
    }
}

extension GitHubContracts10.Users.ProjectsV2.Items {
    public enum Reply {}
}

extension GitHubContracts10.Users.ProjectsV2.Items.Reply {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}

extension GitHubContracts10.Users.ProjectsV2.Items.Reply {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}

extension GitHubContracts10.Users.ProjectsV2.Items.Request.ListQuery.FieldsValue {
    public static var fields: GitHub.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = GitHub.read(Form.Repeated(Swift.String.fields), node) { return .list(value) }
                if let value = GitHub.read(Swift.String.fields, node) { return .text(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .list(let value): try Form.Repeated(Swift.String.fields).serialize(value, into: &node)
                case .text(let value): try Swift.String.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension GitHubContracts10.Users.ProjectsV2.Items.Request.ListQuery {
    public indirect enum FieldsValue: Hashable, Sendable, Form.Coded {
        case text(Swift.String)
        case list([Swift.String])
    }
}

extension GitHubContracts10.Users.ProjectsV2.Items.Reply.ListHeaders {
    public static var names: [Swift.String] { ["Link"] }
    public static var lists: [Swift.String] { [] }
    public static var prefixes: [Swift.String] { [] }

    public init(values: Values, prefixed: [Swift.String: [Swift.String: Swift.String]]) {
        self.init(link: values.link)
    }

    public var values: Values { .init(link: link) }

    public var prefixed: [Swift.String: [Swift.String: Swift.String]] { [:] }
}

extension GitHubContracts10.Users.ProjectsV2.Items.Reply.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Link")
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}

extension GitHubContracts10.Users.ProjectsV2.Items.Request.Create.TypeValue {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "Issue": .issue
            case "PullRequest": .pullRequest
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .issue: "Issue"
        case .pullRequest: "PullRequest"
        case .other(let value): value
        }
    }
}

extension GitHubContracts10.Users.ProjectsV2.Items.Request.Create {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case issue
        case pullRequest
        case other(Swift.String)
    }
}

extension GitHubContracts10.Users.ProjectsV2.Items.Request.GetQuery.FieldsValue {
    public static var fields: GitHub.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = GitHub.read(Form.Repeated(Swift.String.fields), node) { return .list(value) }
                if let value = GitHub.read(Swift.String.fields, node) { return .text(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .list(let value): try Form.Repeated(Swift.String.fields).serialize(value, into: &node)
                case .text(let value): try Swift.String.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension GitHubContracts10.Users.ProjectsV2.Items.Request.GetQuery {
    public indirect enum FieldsValue: Hashable, Sendable, Form.Coded {
        case text(Swift.String)
        case list([Swift.String])
    }
}

extension GitHubContracts10.Users.ProjectsV2.Items.Reply.GetHeaders {
    public static var names: [Swift.String] { ["Link"] }
    public static var lists: [Swift.String] { [] }
    public static var prefixes: [Swift.String] { [] }

    public init(values: Values, prefixed: [Swift.String: [Swift.String: Swift.String]]) {
        self.init(link: values.link)
    }

    public var values: Values { .init(link: link) }

    public var prefixed: [Swift.String: [Swift.String: Swift.String]] { [:] }
}

extension GitHubContracts10.Users.ProjectsV2.Items.Reply.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Link")
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}

extension GitHubContracts10.Users.ProjectsV2.Items.Request.Update.Fields.Value {
    public static var coder: GitHub.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try Swift.String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try Swift.String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension GitHubContracts10.Users.ProjectsV2.Items.Request.Update.Fields {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case text(Swift.String)
        indirect case number(Double)
        case other(JSON)
    }
}

extension GitHubContracts10.Users.ProjectsV2.Items.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Fields: Hashable, Sendable, JSON.Coded {
        public var id: Int64
        public var value: GitHubContracts10.Users.ProjectsV2.Items.Request.Update.Fields.Value?

        public init(id: Int64, value: GitHubContracts10.Users.ProjectsV2.Items.Request.Update.Fields.Value? = nil) {
            self.id = id
            self.value = value
        }
    }
}
