import Coder_Macros
public import Form
public import Form_Macros
public import GitHub
public import GitHub_Types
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

extension GitHubContracts5.Repos.Commits {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CheckSuites: CheckSuites.Interface, Sendable {
        public protocol Interface {
            func list(
                owner: Swift.String,
                repo: Swift.String,
                ref: Swift.String,
                _ query: GitHubContracts5.Repos.Commits.CheckSuites.Request.ListQuery
            ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts5.Repos.Commits.CheckSuites.Reply.ListHeaders, GitHubContracts5.Repos.Commits.CheckSuites.Reply.List>
        }
    }
}

extension GitHubContracts5.Repos.Commits.CheckSuites: HTTP.Interface {}

extension GitHubContracts5.Repos.Commits.CheckSuites.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "repos"
        \.owner
        \.repo
        "commits"
        HTTP.Segments.Reserved<Swift.String>(following: 1)
        "check-suites"
        HTTP.Query.form(GitHubContracts5.Repos.Commits.CheckSuites.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, GitHubContracts5.Repos.Commits.CheckSuites.Reply.ListHeaders>,
                HTTP.Reply.JSON<GitHubContracts5.Repos.Commits.CheckSuites.Reply.List.Codec>
            >,
            GitHub.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(GitHubContracts5.Repos.Commits.CheckSuites.Reply.ListHeaders.self), HTTP.Reply.JSON(GitHubContracts5.Repos.Commits.CheckSuites.Reply.List.coder)),
            or: GitHub.Failure.refusal
        )
    }
}

extension GitHubContracts5.Repos.Commits.CheckSuites {
    public enum Request {}
}

extension GitHubContracts5.Repos.Commits.CheckSuites.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var appId: Int64?
        public var checkName: Swift.String?
        public var perPage: Int64?
        public var page: Int64?

        public init(appId: Int64? = nil, checkName: Swift.String? = nil, perPage: Int64? = nil, page: Int64? = nil) {
            self.appId = appId
            self.checkName = checkName
            self.perPage = perPage
            self.page = page
        }
    }
}

extension GitHubContracts5.Repos.Commits.CheckSuites {
    public enum Reply {}
}

extension GitHubContracts5.Repos.Commits.CheckSuites.Reply {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}

extension GitHubContracts5.Repos.Commits.CheckSuites.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var totalCount: Int64
        public var checkSuites: [GitHub.CheckSuite]

        public init(totalCount: Int64, checkSuites: [GitHub.CheckSuite]) {
            self.totalCount = totalCount
            self.checkSuites = checkSuites
        }
    }
}

extension GitHubContracts5.Repos.Commits.CheckSuites.Reply.ListHeaders {
    public static var names: [Swift.String] { ["Link"] }
    public static var lists: [Swift.String] { [] }
    public static var prefixes: [Swift.String] { [] }

    public init(values: Values, prefixed: [Swift.String: [Swift.String: Swift.String]]) {
        self.init(link: values.link)
    }

    public var values: Values { .init(link: link) }

    public var prefixed: [Swift.String: [Swift.String: Swift.String]] { [:] }
}

extension GitHubContracts5.Repos.Commits.CheckSuites.Reply.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Link")
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}
