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
import JSON

extension GitHubContracts4.Repos.Actions.Runs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ConcurrencyGroups: ConcurrencyGroups.Interface, Sendable {
        public protocol Interface {
            func list(
                owner: Swift.String,
                repo: Swift.String,
                runId: Int64,
                _ query: GitHubContracts4.Repos.Actions.Runs.ConcurrencyGroups.Request.ListQuery
            ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts4.Repos.Actions.Runs.ConcurrencyGroups.Reply.ListHeaders, GitHub.ConcurrencyGroupRunList>
        }
    }
}

extension GitHubContracts4.Repos.Actions.Runs.ConcurrencyGroups: HTTP.Interface {}

extension GitHubContracts4.Repos.Actions.Runs.ConcurrencyGroups.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "repos"
        \.owner
        \.repo
        "actions/runs"
        \.runId
        "concurrency_groups"
        HTTP.Query.form(GitHubContracts4.Repos.Actions.Runs.ConcurrencyGroups.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, GitHubContracts4.Repos.Actions.Runs.ConcurrencyGroups.Reply.ListHeaders>, HTTP.Reply.JSON<GitHub.ConcurrencyGroupRunList.Codec>>,
            GitHub.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(GitHubContracts4.Repos.Actions.Runs.ConcurrencyGroups.Reply.ListHeaders.self), HTTP.Reply.JSON(GitHub.ConcurrencyGroupRunList.coder)),
            or: GitHub.Failure.refusal
        )
    }
}

extension GitHubContracts4.Repos.Actions.Runs.ConcurrencyGroups {
    public enum Request {}
}

extension GitHubContracts4.Repos.Actions.Runs.ConcurrencyGroups.Request {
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

extension GitHubContracts4.Repos.Actions.Runs.ConcurrencyGroups {
    public enum Reply {}
}

extension GitHubContracts4.Repos.Actions.Runs.ConcurrencyGroups.Reply {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}

extension GitHubContracts4.Repos.Actions.Runs.ConcurrencyGroups.Reply.ListHeaders {
    public static var names: [Swift.String] { ["Link"] }
    public static var lists: [Swift.String] { [] }
    public static var prefixes: [Swift.String] { [] }

    public init(values: Values, prefixed: [Swift.String: [Swift.String: Swift.String]]) {
        self.init(link: values.link)
    }

    public var values: Values { .init(link: link) }

    public var prefixed: [Swift.String: [Swift.String: Swift.String]] { [:] }
}

extension GitHubContracts4.Repos.Actions.Runs.ConcurrencyGroups.Reply.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Link")
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}
