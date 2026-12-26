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

extension GitHubContracts7.Repos {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Stargazers: Stargazers.Interface, Sendable {
        public protocol Interface {
            var count: GitHubContracts7.Repos.Stargazers.Count { get }
            var history: GitHubContracts7.Repos.Stargazers.History { get }
            func list(
                owner: Swift.String,
                repo: Swift.String,
                _ query: GitHubContracts7.Repos.Stargazers.Request.ListQuery
            ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts7.Repos.Stargazers.Reply.ListHeaders, [GitHub.SimpleUser]>
            func timed(
                owner: Swift.String,
                repo: Swift.String,
                _ query: GitHubContracts7.Repos.Stargazers.Request.TimedQuery
            ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts7.Repos.Stargazers.Reply.TimedHeaders, [GitHub.Stargazer]>
        }
    }
}

extension GitHubContracts7.Repos.Stargazers: HTTP.Interface {}

extension GitHubContracts7.Repos.Stargazers.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "repos"
        \.owner
        \.repo
        "stargazers"
        HTTP.Query.form(GitHubContracts7.Repos.Stargazers.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, GitHubContracts7.Repos.Stargazers.Reply.ListHeaders>, HTTP.Reply.JSON<[GitHub.SimpleUser].Codec>>,
            GitHub.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(GitHubContracts7.Repos.Stargazers.Reply.ListHeaders.self), HTTP.Reply.JSON([GitHub.SimpleUser].coder)), or: GitHub.Failure.refusal)
    }
}

extension GitHubContracts7.Repos.Stargazers.Timed: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "repos"
        \.owner
        \.repo
        "stargazers"
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "Accept"), .init(unchecked: "application/vnd.github.star+json"))
        HTTP.Query.form(GitHubContracts7.Repos.Stargazers.Request.TimedQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, GitHubContracts7.Repos.Stargazers.Reply.TimedHeaders>, HTTP.Reply.JSON<[GitHub.Stargazer].Codec>>,
            GitHub.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(GitHubContracts7.Repos.Stargazers.Reply.TimedHeaders.self), HTTP.Reply.JSON([GitHub.Stargazer].coder)), or: GitHub.Failure.refusal)
    }
}

extension GitHubContracts7.Repos.Stargazers {
    public enum Request {}
}

extension GitHubContracts7.Repos.Stargazers.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var perPage: Int64?
        public var page: Int64?

        public init(perPage: Int64? = nil, page: Int64? = nil) {
            self.perPage = perPage
            self.page = page
        }
    }
}

extension GitHubContracts7.Repos.Stargazers.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct TimedQuery: Hashable, Sendable, Form.Coded {
        public var perPage: Int64?
        public var page: Int64?

        public init(perPage: Int64? = nil, page: Int64? = nil) {
            self.perPage = perPage
            self.page = page
        }
    }
}

extension GitHubContracts7.Repos.Stargazers {
    public enum Reply {}
}

extension GitHubContracts7.Repos.Stargazers.Reply {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}

extension GitHubContracts7.Repos.Stargazers.Reply {
    public struct TimedHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}

extension GitHubContracts7.Repos.Stargazers.Reply.ListHeaders {
    public static var names: [Swift.String] { ["Link"] }
    public static var lists: [Swift.String] { [] }
    public static var prefixes: [Swift.String] { [] }

    public init(values: Values, prefixed: [Swift.String: [Swift.String: Swift.String]]) {
        self.init(link: values.link)
    }

    public var values: Values { .init(link: link) }

    public var prefixed: [Swift.String: [Swift.String: Swift.String]] { [:] }
}

extension GitHubContracts7.Repos.Stargazers.Reply.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Link")
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}

extension GitHubContracts7.Repos.Stargazers.Reply.TimedHeaders {
    public static var names: [Swift.String] { ["Link"] }
    public static var lists: [Swift.String] { [] }
    public static var prefixes: [Swift.String] { [] }

    public init(values: Values, prefixed: [Swift.String: [Swift.String: Swift.String]]) {
        self.init(link: values.link)
    }

    public var values: Values { .init(link: link) }

    public var prefixed: [Swift.String: [Swift.String: Swift.String]] { [:] }
}

extension GitHubContracts7.Repos.Stargazers.Reply.TimedHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Link")
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}
