import Coder_Macros
public import Form
public import Form_Macros
public import GitHub
public import GitHub_Types
public import GitHub_Types_1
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

extension GitHubContracts10.Users {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ProjectsV2: ProjectsV2.Interface, Sendable {
        public protocol Interface {
            var fields: GitHubContracts10.Users.ProjectsV2.Fields { get }
            var items: GitHubContracts10.Users.ProjectsV2.Items { get }
            var views: GitHubContracts10.Users.ProjectsV2.Views { get }
            func viewsProjectNumber(
                userId: Swift.String,
                projectNumber: Int64,
                _ request: GitHubContracts10.Users.ProjectsV2.Request.ViewsProjectNumber
            ) async throws(GitHub.Failure) -> GitHub.ProjectsV2View
            func list(
                username: Swift.String,
                _ query: GitHubContracts10.Users.ProjectsV2.Request.ListQuery
            ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts10.Users.ProjectsV2.Reply.ListHeaders, [GitHub.ProjectsV2]>
            func get(username: Swift.String, projectNumber: Int64) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts10.Users.ProjectsV2.Reply.GetHeaders, GitHub.ProjectsV2>
        }
    }
}

extension GitHubContracts10.Users.ProjectsV2: HTTP.Interface {}

extension GitHubContracts10.Users.ProjectsV2.ViewsProjectNumber: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "users"
        \.userId
        "projectsV2"
        \.projectNumber
        "views"
        HTTP.Body.json(GitHubContracts10.Users.ProjectsV2.Request.ViewsProjectNumber.self)
    }
}

extension GitHubContracts10.Users.ProjectsV2.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "users"
        \.username
        "projectsV2"
        HTTP.Query.form(GitHubContracts10.Users.ProjectsV2.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, GitHubContracts10.Users.ProjectsV2.Reply.ListHeaders>, HTTP.Reply.JSON<[GitHub.ProjectsV2].Codec>>,
            GitHub.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(GitHubContracts10.Users.ProjectsV2.Reply.ListHeaders.self), HTTP.Reply.JSON([GitHub.ProjectsV2].coder)), or: GitHub.Failure.refusal)
    }
}

extension GitHubContracts10.Users.ProjectsV2.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "users"
        \.username
        "projectsV2"
        \.projectNumber
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, GitHubContracts10.Users.ProjectsV2.Reply.GetHeaders>, HTTP.Reply.JSON<GitHub.ProjectsV2.Codec>>,
            GitHub.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(GitHubContracts10.Users.ProjectsV2.Reply.GetHeaders.self), HTTP.Reply.JSON(GitHub.ProjectsV2.coder)), or: GitHub.Failure.refusal)
    }
}

extension GitHubContracts10.Users.ProjectsV2 {
    public enum Request {}
}

extension GitHubContracts10.Users.ProjectsV2.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ViewsProjectNumber: Hashable, Sendable, JSON.Coded {
        public var name: Swift.String
        public var layout: GitHubContracts10.Users.ProjectsV2.Request.ViewsProjectNumber.Layout
        public var filter: Swift.String?
        public var visibleFields: [Int64]?
        public var sortBy: [[GitHubContracts10.Users.ProjectsV2.Request.ViewsProjectNumber.SortBy]]?
        public var groupBy: [Int64]?
        public var verticalGroupBy: [Int64]?

        public init(
            name: Swift.String,
            layout: GitHubContracts10.Users.ProjectsV2.Request.ViewsProjectNumber.Layout,
            filter: Swift.String? = nil,
            visibleFields: [Int64]? = nil,
            sortBy: [[GitHubContracts10.Users.ProjectsV2.Request.ViewsProjectNumber.SortBy]]? = nil,
            groupBy: [Int64]? = nil,
            verticalGroupBy: [Int64]? = nil
        ) {
            self.name = name
            self.layout = layout
            self.filter = filter
            self.visibleFields = visibleFields
            self.sortBy = sortBy
            self.groupBy = groupBy
            self.verticalGroupBy = verticalGroupBy
        }
    }
}

extension GitHubContracts10.Users.ProjectsV2.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var q: Swift.String?
        public var before: Swift.String?
        public var after: Swift.String?
        public var perPage: Int64?

        public init(q: Swift.String? = nil, before: Swift.String? = nil, after: Swift.String? = nil, perPage: Int64? = nil) {
            self.q = q
            self.before = before
            self.after = after
            self.perPage = perPage
        }
    }
}

extension GitHubContracts10.Users.ProjectsV2 {
    public enum Reply {}
}

extension GitHubContracts10.Users.ProjectsV2.Reply {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}

extension GitHubContracts10.Users.ProjectsV2.Reply {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}

extension GitHubContracts10.Users.ProjectsV2.Request.ViewsProjectNumber.Layout {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "table": .table
            case "board": .board
            case "roadmap": .roadmap
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .table: "table"
        case .board: "board"
        case .roadmap: "roadmap"
        case .other(let value): value
        }
    }
}

extension GitHubContracts10.Users.ProjectsV2.Request.ViewsProjectNumber.SortBy {
    public static var coder: GitHub.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isNumber { return .integer(try Int64.coder.parse(json: json)) }
                if json.isString { return .text(try Swift.String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .integer(let value): try Int64.coder.json(value)
                case .text(let value): try Swift.String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension GitHubContracts10.Users.ProjectsV2.Request.ViewsProjectNumber {
    public enum Layout: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case table
        case board
        case roadmap
        case other(Swift.String)
    }
}

extension GitHubContracts10.Users.ProjectsV2.Request.ViewsProjectNumber {
    public enum SortBy: Hashable, Sendable, JSON.Coded {
        indirect case integer(Int64)
        indirect case text(Swift.String)
        case other(JSON)
    }
}

extension GitHubContracts10.Users.ProjectsV2.Reply.ListHeaders {
    public static var names: [Swift.String] { ["Link"] }
    public static var lists: [Swift.String] { [] }
    public static var prefixes: [Swift.String] { [] }

    public init(values: Values, prefixed: [Swift.String: [Swift.String: Swift.String]]) {
        self.init(link: values.link)
    }

    public var values: Values { .init(link: link) }

    public var prefixed: [Swift.String: [Swift.String: Swift.String]] { [:] }
}

extension GitHubContracts10.Users.ProjectsV2.Reply.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Link")
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}

extension GitHubContracts10.Users.ProjectsV2.Reply.GetHeaders {
    public static var names: [Swift.String] { ["Link"] }
    public static var lists: [Swift.String] { [] }
    public static var prefixes: [Swift.String] { [] }

    public init(values: Values, prefixed: [Swift.String: [Swift.String: Swift.String]]) {
        self.init(link: values.link)
    }

    public var values: Values { .init(link: link) }

    public var prefixed: [Swift.String: [Swift.String: Swift.String]] { [:] }
}

extension GitHubContracts10.Users.ProjectsV2.Reply.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Link")
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}
