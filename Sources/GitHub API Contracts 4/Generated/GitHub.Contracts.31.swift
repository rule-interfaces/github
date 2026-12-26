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

extension GitHubContracts4.Repos.Actions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Runners: Runners.Interface, Sendable {
        public protocol Interface {
            var deprecations: GitHubContracts4.Repos.Actions.Runners.Deprecations { get }
            var downloads: GitHubContracts4.Repos.Actions.Runners.Downloads { get }
            var generateJitconfig: GitHubContracts4.Repos.Actions.Runners.GenerateJitconfig { get }
            var registrationToken: GitHubContracts4.Repos.Actions.Runners.RegistrationToken { get }
            var removeToken: GitHubContracts4.Repos.Actions.Runners.RemoveToken { get }
            var labels: GitHubContracts4.Repos.Actions.Runners.Labels { get }
            func list(
                owner: Swift.String,
                repo: Swift.String,
                _ query: GitHubContracts4.Repos.Actions.Runners.Request.ListQuery
            ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts4.Repos.Actions.Runners.Reply.ListHeaders, GitHubContracts4.Repos.Actions.Runners.Reply.List>
            func get(owner: Swift.String, repo: Swift.String, runnerId: Int64) async throws(GitHub.Failure) -> GitHub.Runner
            func delete(owner: Swift.String, repo: Swift.String, runnerId: Int64) async throws(GitHub.Failure)
        }
    }
}

extension GitHubContracts4.Repos.Actions.Runners: HTTP.Interface {}

extension GitHubContracts4.Repos.Actions.Runners.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "repos"
        \.owner
        \.repo
        "actions/runners"
        HTTP.Query.form(GitHubContracts4.Repos.Actions.Runners.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, GitHubContracts4.Repos.Actions.Runners.Reply.ListHeaders>,
                HTTP.Reply.JSON<GitHubContracts4.Repos.Actions.Runners.Reply.List.Codec>
            >,
            GitHub.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(GitHubContracts4.Repos.Actions.Runners.Reply.ListHeaders.self), HTTP.Reply.JSON(GitHubContracts4.Repos.Actions.Runners.Reply.List.coder)),
            or: GitHub.Failure.refusal
        )
    }
}

extension GitHubContracts4.Repos.Actions.Runners.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("repos/{}/{}/actions/runners/downloads")
        "repos"
        \.owner
        \.repo
        "actions/runners"
        \.runnerId
    }
}

extension GitHubContracts4.Repos.Actions.Runners.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "repos"
        \.owner
        \.repo
        "actions/runners"
        \.runnerId
    }
}

extension GitHubContracts4.Repos.Actions.Runners {
    public enum Request {}
}

extension GitHubContracts4.Repos.Actions.Runners.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var name: Swift.String?
        public var perPage: Int64?
        public var page: Int64?

        public init(name: Swift.String? = nil, perPage: Int64? = nil, page: Int64? = nil) {
            self.name = name
            self.perPage = perPage
            self.page = page
        }
    }
}

extension GitHubContracts4.Repos.Actions.Runners {
    public enum Reply {}
}

extension GitHubContracts4.Repos.Actions.Runners.Reply {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}

extension GitHubContracts4.Repos.Actions.Runners.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var totalCount: Int64
        public var runners: [GitHub.Runner]

        public init(totalCount: Int64, runners: [GitHub.Runner]) {
            self.totalCount = totalCount
            self.runners = runners
        }
    }
}

extension GitHubContracts4.Repos.Actions.Runners.Reply.ListHeaders {
    public static var names: [Swift.String] { ["Link"] }
    public static var lists: [Swift.String] { [] }
    public static var prefixes: [Swift.String] { [] }

    public init(values: Values, prefixed: [Swift.String: [Swift.String: Swift.String]]) {
        self.init(link: values.link)
    }

    public var values: Values { .init(link: link) }

    public var prefixed: [Swift.String: [Swift.String: Swift.String]] { [:] }
}

extension GitHubContracts4.Repos.Actions.Runners.Reply.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Link")
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}
