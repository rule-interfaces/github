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

extension GitHubContracts10.User {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Starred: Starred.Interface, Sendable {
        public protocol Interface {
            func list(
                _ query: GitHubContracts10.User.Starred.Request.ListQuery
            ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts10.User.Starred.Reply.ListHeaders, [GitHub.Repository]>
            func get(owner: Swift.String, repo: Swift.String) async throws(GitHub.Failure)
            func replace(owner: Swift.String, repo: Swift.String) async throws(GitHub.Failure)
            func delete(owner: Swift.String, repo: Swift.String) async throws(GitHub.Failure)
            func timed(
                _ query: GitHubContracts10.User.Starred.Request.TimedQuery
            ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts10.User.Starred.Reply.TimedHeaders, [GitHub.StarredRepository]>
        }
    }
}

extension GitHubContracts10.User.Starred: HTTP.Interface {}

extension GitHubContracts10.User.Starred.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "user/starred"
        HTTP.Query.form(GitHubContracts10.User.Starred.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, GitHubContracts10.User.Starred.Reply.ListHeaders>, HTTP.Reply.JSON<[GitHub.Repository].Codec>>,
            GitHub.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(GitHubContracts10.User.Starred.Reply.ListHeaders.self), HTTP.Reply.JSON([GitHub.Repository].coder)), or: GitHub.Failure.refusal)
    }
}

extension GitHubContracts10.User.Starred.Get: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "user/starred"
        \.owner
        \.repo
    }
}

extension GitHubContracts10.User.Starred.Replace: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "user/starred"
        \.owner
        \.repo
    }
}

extension GitHubContracts10.User.Starred.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "user/starred"
        \.owner
        \.repo
    }
}

extension GitHubContracts10.User.Starred.Timed: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "user/starred"
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "Accept"), .init(unchecked: "application/vnd.github.star+json"))
        HTTP.Query.form(GitHubContracts10.User.Starred.Request.TimedQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, GitHubContracts10.User.Starred.Reply.TimedHeaders>, HTTP.Reply.JSON<[GitHub.StarredRepository].Codec>>,
            GitHub.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(GitHubContracts10.User.Starred.Reply.TimedHeaders.self), HTTP.Reply.JSON([GitHub.StarredRepository].coder)), or: GitHub.Failure.refusal)
    }
}

extension GitHubContracts10.User.Starred {
    public enum Request {}
}

extension GitHubContracts10.User.Starred.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var sort: GitHubContracts10.User.Starred.Request.ListQuery.Sort?
        public var direction: GitHubContracts10.User.Starred.Request.ListQuery.Direction?
        public var perPage: Int64?
        public var page: Int64?

        public init(
            sort: GitHubContracts10.User.Starred.Request.ListQuery.Sort? = nil,
            direction: GitHubContracts10.User.Starred.Request.ListQuery.Direction? = nil,
            perPage: Int64? = nil,
            page: Int64? = nil
        ) {
            self.sort = sort
            self.direction = direction
            self.perPage = perPage
            self.page = page
        }
    }
}

extension GitHubContracts10.User.Starred.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct TimedQuery: Hashable, Sendable, Form.Coded {
        public var sort: GitHubContracts10.User.Starred.Request.TimedQuery.Sort?
        public var direction: GitHubContracts10.User.Starred.Request.TimedQuery.Direction?
        public var perPage: Int64?
        public var page: Int64?

        public init(
            sort: GitHubContracts10.User.Starred.Request.TimedQuery.Sort? = nil,
            direction: GitHubContracts10.User.Starred.Request.TimedQuery.Direction? = nil,
            perPage: Int64? = nil,
            page: Int64? = nil
        ) {
            self.sort = sort
            self.direction = direction
            self.perPage = perPage
            self.page = page
        }
    }
}

extension GitHubContracts10.User.Starred {
    public enum Reply {}
}

extension GitHubContracts10.User.Starred.Reply {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}

extension GitHubContracts10.User.Starred.Reply {
    public struct TimedHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}

extension GitHubContracts10.User.Starred.Request.ListQuery.Sort {
    public var description: Swift.String { rawValue }
}

extension GitHubContracts10.User.Starred.Request.ListQuery.Direction {
    public var description: Swift.String { rawValue }
}

extension GitHubContracts10.User.Starred.Request.ListQuery {
    public enum Sort: Swift.String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case created
        case updated
    }
}

extension GitHubContracts10.User.Starred.Request.ListQuery {
    public enum Direction: Swift.String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension GitHubContracts10.User.Starred.Reply.ListHeaders {
    public static var names: [Swift.String] { ["Link"] }
    public static var lists: [Swift.String] { [] }
    public static var prefixes: [Swift.String] { [] }

    public init(values: Values, prefixed: [Swift.String: [Swift.String: Swift.String]]) {
        self.init(link: values.link)
    }

    public var values: Values { .init(link: link) }

    public var prefixed: [Swift.String: [Swift.String: Swift.String]] { [:] }
}

extension GitHubContracts10.User.Starred.Reply.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Link")
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}

extension GitHubContracts10.User.Starred.Request.TimedQuery.Sort {
    public var description: Swift.String { rawValue }
}

extension GitHubContracts10.User.Starred.Request.TimedQuery.Direction {
    public var description: Swift.String { rawValue }
}

extension GitHubContracts10.User.Starred.Request.TimedQuery {
    public enum Sort: Swift.String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case created
        case updated
    }
}

extension GitHubContracts10.User.Starred.Request.TimedQuery {
    public enum Direction: Swift.String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension GitHubContracts10.User.Starred.Reply.TimedHeaders {
    public static var names: [Swift.String] { ["Link"] }
    public static var lists: [Swift.String] { [] }
    public static var prefixes: [Swift.String] { [] }

    public init(values: Values, prefixed: [Swift.String: [Swift.String: Swift.String]]) {
        self.init(link: values.link)
    }

    public var values: Values { .init(link: link) }

    public var prefixed: [Swift.String: [Swift.String: Swift.String]] { [:] }
}

extension GitHubContracts10.User.Starred.Reply.TimedHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Link")
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}
