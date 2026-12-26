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

extension GitHubContracts10.Users {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Repos: Repos.Interface, Sendable {
        public protocol Interface {
            func list(
                username: Swift.String,
                _ query: GitHubContracts10.Users.Repos.Request.ListQuery
            ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts10.Users.Repos.Reply.ListHeaders, [GitHub.MinimalRepository]>
        }
    }
}

extension GitHubContracts10.Users.Repos: HTTP.Interface {}

extension GitHubContracts10.Users.Repos.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "users"
        \.username
        "repos"
        HTTP.Query.form(GitHubContracts10.Users.Repos.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, GitHubContracts10.Users.Repos.Reply.ListHeaders>, HTTP.Reply.JSON<[GitHub.MinimalRepository].Codec>>,
            GitHub.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(GitHubContracts10.Users.Repos.Reply.ListHeaders.self), HTTP.Reply.JSON([GitHub.MinimalRepository].coder)), or: GitHub.Failure.refusal)
    }
}

extension GitHubContracts10.Users.Repos {
    public enum Request {}
}

extension GitHubContracts10.Users.Repos.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var type: GitHubContracts10.Users.Repos.Request.ListQuery.TypeValue?
        public var sort: GitHubContracts10.Users.Repos.Request.ListQuery.Sort?
        public var direction: GitHubContracts10.Users.Repos.Request.ListQuery.Direction?
        public var perPage: Int64?
        public var page: Int64?

        public init(
            type: GitHubContracts10.Users.Repos.Request.ListQuery.TypeValue? = nil,
            sort: GitHubContracts10.Users.Repos.Request.ListQuery.Sort? = nil,
            direction: GitHubContracts10.Users.Repos.Request.ListQuery.Direction? = nil,
            perPage: Int64? = nil,
            page: Int64? = nil
        ) {
            self.type = type
            self.sort = sort
            self.direction = direction
            self.perPage = perPage
            self.page = page
        }
    }
}

extension GitHubContracts10.Users.Repos {
    public enum Reply {}
}

extension GitHubContracts10.Users.Repos.Reply {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}

extension GitHubContracts10.Users.Repos.Request.ListQuery.TypeValue {
    public var description: Swift.String { rawValue }
}

extension GitHubContracts10.Users.Repos.Request.ListQuery.Sort {
    public var description: Swift.String { rawValue }
}

extension GitHubContracts10.Users.Repos.Request.ListQuery.Direction {
    public var description: Swift.String { rawValue }
}

extension GitHubContracts10.Users.Repos.Request.ListQuery {
    public enum TypeValue: Swift.String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case all
        case owner
        case member
    }
}

extension GitHubContracts10.Users.Repos.Request.ListQuery {
    public enum Sort: Swift.String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case created
        case updated
        case pushed
        case fullName = "full_name"
    }
}

extension GitHubContracts10.Users.Repos.Request.ListQuery {
    public enum Direction: Swift.String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension GitHubContracts10.Users.Repos.Reply.ListHeaders {
    public static var names: [Swift.String] { ["Link"] }
    public static var lists: [Swift.String] { [] }
    public static var prefixes: [Swift.String] { [] }

    public init(values: Values, prefixed: [Swift.String: [Swift.String: Swift.String]]) {
        self.init(link: values.link)
    }

    public var values: Values { .init(link: link) }

    public var prefixed: [Swift.String: [Swift.String: Swift.String]] { [:] }
}

extension GitHubContracts10.Users.Repos.Reply.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Link")
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}
