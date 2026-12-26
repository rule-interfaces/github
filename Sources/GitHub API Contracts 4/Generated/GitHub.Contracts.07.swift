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

extension GitHubContracts4.Repos.Actions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ConcurrencyGroups: ConcurrencyGroups.Interface, Sendable {
        public protocol Interface {
            func list(
                owner: Swift.String,
                repo: Swift.String,
                _ query: GitHubContracts4.Repos.Actions.ConcurrencyGroups.Request.ListOwnerRepoQuery
            ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts4.Repos.Actions.ConcurrencyGroups.Reply.ListOwnerRepoQueryHeaders, GitHub.ConcurrencyGroupList>
            func list(
                owner: Swift.String,
                repo: Swift.String,
                concurrencyGroupName: Swift.String,
                _ query: GitHubContracts4.Repos.Actions.ConcurrencyGroups.Request.ListOwnerRepoConcurrencyGroupNameQuery
            ) async throws(GitHub.Failure) -> GitHub.ConcurrencyGroup
        }
    }
}

extension GitHubContracts4.Repos.Actions.ConcurrencyGroups: HTTP.Interface {}

extension GitHubContracts4.Repos.Actions.ConcurrencyGroups.ListOwnerRepoQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "repos"
        \.owner
        \.repo
        "actions/concurrency_groups"
        HTTP.Query.form(GitHubContracts4.Repos.Actions.ConcurrencyGroups.Request.ListOwnerRepoQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, GitHubContracts4.Repos.Actions.ConcurrencyGroups.Reply.ListOwnerRepoQueryHeaders>,
                HTTP.Reply.JSON<GitHub.ConcurrencyGroupList.Codec>
            >,
            GitHub.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(GitHubContracts4.Repos.Actions.ConcurrencyGroups.Reply.ListOwnerRepoQueryHeaders.self), HTTP.Reply.JSON(GitHub.ConcurrencyGroupList.coder)),
            or: GitHub.Failure.refusal
        )
    }
}

extension GitHubContracts4.Repos.Actions.ConcurrencyGroups.ListOwnerRepoConcurrencyGroupName: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "repos"
        \.owner
        \.repo
        "actions/concurrency_groups"
        \.concurrencyGroupName
        HTTP.Query.form(GitHubContracts4.Repos.Actions.ConcurrencyGroups.Request.ListOwnerRepoConcurrencyGroupNameQuery.self)
    }
}

extension GitHubContracts4.Repos.Actions.ConcurrencyGroups {
    public enum Request {}
}

extension GitHubContracts4.Repos.Actions.ConcurrencyGroups.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListOwnerRepoQuery: Hashable, Sendable, Form.Coded {
        public var perPage: Int64?
        public var after: Swift.String?

        public init(perPage: Int64? = nil, after: Swift.String? = nil) {
            self.perPage = perPage
            self.after = after
        }
    }
}

extension GitHubContracts4.Repos.Actions.ConcurrencyGroups.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListOwnerRepoConcurrencyGroupNameQuery: Hashable, Sendable, Form.Coded {
        public var aheadOfRun: Int64?
        public var aheadOfJob: Int64?

        public init(aheadOfRun: Int64? = nil, aheadOfJob: Int64? = nil) {
            self.aheadOfRun = aheadOfRun
            self.aheadOfJob = aheadOfJob
        }
    }
}

extension GitHubContracts4.Repos.Actions.ConcurrencyGroups {
    public enum Reply {}
}

extension GitHubContracts4.Repos.Actions.ConcurrencyGroups.Reply {
    public struct ListOwnerRepoQueryHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}

extension GitHubContracts4.Repos.Actions.ConcurrencyGroups.Reply.ListOwnerRepoQueryHeaders {
    public static var names: [Swift.String] { ["Link"] }
    public static var lists: [Swift.String] { [] }
    public static var prefixes: [Swift.String] { [] }

    public init(values: Values, prefixed: [Swift.String: [Swift.String: Swift.String]]) {
        self.init(link: values.link)
    }

    public var values: Values { .init(link: link) }

    public var prefixed: [Swift.String: [Swift.String: Swift.String]] { [:] }
}

extension GitHubContracts4.Repos.Actions.ConcurrencyGroups.Reply.ListOwnerRepoQueryHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Link")
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}
