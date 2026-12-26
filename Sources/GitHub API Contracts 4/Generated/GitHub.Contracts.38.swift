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

extension GitHubContracts4.Repos.Actions.Runs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Jobs: Jobs.Interface, Sendable {
        public protocol Interface {
            func list(
                owner: Swift.String,
                repo: Swift.String,
                runId: Int64,
                _ query: GitHubContracts4.Repos.Actions.Runs.Jobs.Request.ListQuery
            ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts4.Repos.Actions.Runs.Jobs.Reply.ListHeaders, GitHubContracts4.Repos.Actions.Runs.Jobs.Reply.List>
        }
    }
}

extension GitHubContracts4.Repos.Actions.Runs.Jobs: HTTP.Interface {}

extension GitHubContracts4.Repos.Actions.Runs.Jobs.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "repos"
        \.owner
        \.repo
        "actions/runs"
        \.runId
        "jobs"
        HTTP.Query.form(GitHubContracts4.Repos.Actions.Runs.Jobs.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, GitHubContracts4.Repos.Actions.Runs.Jobs.Reply.ListHeaders>,
                HTTP.Reply.JSON<GitHubContracts4.Repos.Actions.Runs.Jobs.Reply.List.Codec>
            >,
            GitHub.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(GitHubContracts4.Repos.Actions.Runs.Jobs.Reply.ListHeaders.self), HTTP.Reply.JSON(GitHubContracts4.Repos.Actions.Runs.Jobs.Reply.List.coder)),
            or: GitHub.Failure.refusal
        )
    }
}

extension GitHubContracts4.Repos.Actions.Runs.Jobs {
    public enum Request {}
}

extension GitHubContracts4.Repos.Actions.Runs.Jobs.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var filter: GitHubContracts4.Repos.Actions.Runs.Jobs.Request.ListQuery.Filter?
        public var perPage: Int64?
        public var page: Int64?

        public init(filter: GitHubContracts4.Repos.Actions.Runs.Jobs.Request.ListQuery.Filter? = nil, perPage: Int64? = nil, page: Int64? = nil) {
            self.filter = filter
            self.perPage = perPage
            self.page = page
        }
    }
}

extension GitHubContracts4.Repos.Actions.Runs.Jobs {
    public enum Reply {}
}

extension GitHubContracts4.Repos.Actions.Runs.Jobs.Reply {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}

extension GitHubContracts4.Repos.Actions.Runs.Jobs.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var totalCount: Int64
        public var jobs: [GitHub.Job]

        public init(totalCount: Int64, jobs: [GitHub.Job]) {
            self.totalCount = totalCount
            self.jobs = jobs
        }
    }
}

extension GitHubContracts4.Repos.Actions.Runs.Jobs.Request.ListQuery.Filter {
    public var description: Swift.String { rawValue }
}

extension GitHubContracts4.Repos.Actions.Runs.Jobs.Request.ListQuery {
    public enum Filter: Swift.String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case latest
        case all
    }
}

extension GitHubContracts4.Repos.Actions.Runs.Jobs.Reply.ListHeaders {
    public static var names: [Swift.String] { ["Link"] }
    public static var lists: [Swift.String] { [] }
    public static var prefixes: [Swift.String] { [] }

    public init(values: Values, prefixed: [Swift.String: [Swift.String: Swift.String]]) {
        self.init(link: values.link)
    }

    public var values: Values { .init(link: link) }

    public var prefixed: [Swift.String: [Swift.String: Swift.String]] { [:] }
}

extension GitHubContracts4.Repos.Actions.Runs.Jobs.Reply.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Link")
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}
