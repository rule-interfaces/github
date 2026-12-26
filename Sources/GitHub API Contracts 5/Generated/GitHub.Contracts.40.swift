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
    public struct CheckRuns: CheckRuns.Interface, Sendable {
        public protocol Interface {
            func list(
                owner: Swift.String,
                repo: Swift.String,
                ref: Swift.String,
                _ query: GitHubContracts5.Repos.Commits.CheckRuns.Request.ListQuery
            ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts5.Repos.Commits.CheckRuns.Reply.ListHeaders, GitHubContracts5.Repos.Commits.CheckRuns.Reply.List>
        }
    }
}

extension GitHubContracts5.Repos.Commits.CheckRuns: HTTP.Interface {}

extension GitHubContracts5.Repos.Commits.CheckRuns.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "repos"
        \.owner
        \.repo
        "commits"
        HTTP.Segments.Reserved<Swift.String>(following: 1)
        "check-runs"
        HTTP.Query.form(GitHubContracts5.Repos.Commits.CheckRuns.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, GitHubContracts5.Repos.Commits.CheckRuns.Reply.ListHeaders>,
                HTTP.Reply.JSON<GitHubContracts5.Repos.Commits.CheckRuns.Reply.List.Codec>
            >,
            GitHub.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(GitHubContracts5.Repos.Commits.CheckRuns.Reply.ListHeaders.self), HTTP.Reply.JSON(GitHubContracts5.Repos.Commits.CheckRuns.Reply.List.coder)),
            or: GitHub.Failure.refusal
        )
    }
}

extension GitHubContracts5.Repos.Commits.CheckRuns {
    public enum Request {}
}

extension GitHubContracts5.Repos.Commits.CheckRuns.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var checkName: Swift.String?
        public var status: GitHubContracts5.Repos.Commits.CheckRuns.Request.ListQuery.Status?
        public var filter: GitHubContracts5.Repos.Commits.CheckRuns.Request.ListQuery.Filter?
        public var perPage: Int64?
        public var page: Int64?
        public var appId: Int64?

        public init(
            checkName: Swift.String? = nil,
            status: GitHubContracts5.Repos.Commits.CheckRuns.Request.ListQuery.Status? = nil,
            filter: GitHubContracts5.Repos.Commits.CheckRuns.Request.ListQuery.Filter? = nil,
            perPage: Int64? = nil,
            page: Int64? = nil,
            appId: Int64? = nil
        ) {
            self.checkName = checkName
            self.status = status
            self.filter = filter
            self.perPage = perPage
            self.page = page
            self.appId = appId
        }
    }
}

extension GitHubContracts5.Repos.Commits.CheckRuns {
    public enum Reply {}
}

extension GitHubContracts5.Repos.Commits.CheckRuns.Reply {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}

extension GitHubContracts5.Repos.Commits.CheckRuns.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var totalCount: Int64
        public var checkRuns: [GitHub.CheckRun]

        public init(totalCount: Int64, checkRuns: [GitHub.CheckRun]) {
            self.totalCount = totalCount
            self.checkRuns = checkRuns
        }
    }
}

extension GitHubContracts5.Repos.Commits.CheckRuns.Request.ListQuery.Status {
    public var description: Swift.String { rawValue }
}

extension GitHubContracts5.Repos.Commits.CheckRuns.Request.ListQuery.Filter {
    public var description: Swift.String { rawValue }
}

extension GitHubContracts5.Repos.Commits.CheckRuns.Request.ListQuery {
    public enum Status: Swift.String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case queued
        case inProgress = "in_progress"
        case completed
    }
}

extension GitHubContracts5.Repos.Commits.CheckRuns.Request.ListQuery {
    public enum Filter: Swift.String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case latest
        case all
    }
}

extension GitHubContracts5.Repos.Commits.CheckRuns.Reply.ListHeaders {
    public static var names: [Swift.String] { ["Link"] }
    public static var lists: [Swift.String] { [] }
    public static var prefixes: [Swift.String] { [] }

    public init(values: Values, prefixed: [Swift.String: [Swift.String: Swift.String]]) {
        self.init(link: values.link)
    }

    public var values: Values { .init(link: link) }

    public var prefixed: [Swift.String: [Swift.String: Swift.String]] { [:] }
}

extension GitHubContracts5.Repos.Commits.CheckRuns.Reply.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Link")
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}
