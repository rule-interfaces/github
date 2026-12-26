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

extension GitHubContracts1.Orgs.Actions.RunnerGroups {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Runners: Runners.Interface, Sendable {
        public protocol Interface {
            func list(
                org: Swift.String,
                runnerGroupId: Int64,
                _ query: GitHubContracts1.Orgs.Actions.RunnerGroups.Runners.Request.ListQuery
            ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts1.Orgs.Actions.RunnerGroups.Runners.Reply.ListHeaders, GitHubContracts1.Orgs.Actions.RunnerGroups.Runners.Reply.List>
            func replace(org: Swift.String, runnerGroupId: Int64, _ request: GitHubContracts1.Orgs.Actions.RunnerGroups.Runners.Request.ReplaceOrgRunnerGroupIdRequest) async throws(GitHub.Failure)
            func replace(org: Swift.String, runnerGroupId: Int64, runnerId: Int64) async throws(GitHub.Failure)
            func delete(org: Swift.String, runnerGroupId: Int64, runnerId: Int64) async throws(GitHub.Failure)
        }
    }
}

extension GitHubContracts1.Orgs.Actions.RunnerGroups.Runners: HTTP.Interface {}

extension GitHubContracts1.Orgs.Actions.RunnerGroups.Runners.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "orgs"
        \.org
        "actions/runner-groups"
        \.runnerGroupId
        "runners"
        HTTP.Query.form(GitHubContracts1.Orgs.Actions.RunnerGroups.Runners.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, GitHubContracts1.Orgs.Actions.RunnerGroups.Runners.Reply.ListHeaders>,
                HTTP.Reply.JSON<GitHubContracts1.Orgs.Actions.RunnerGroups.Runners.Reply.List.Codec>
            >,
            GitHub.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(GitHubContracts1.Orgs.Actions.RunnerGroups.Runners.Reply.ListHeaders.self),
                HTTP.Reply.JSON(GitHubContracts1.Orgs.Actions.RunnerGroups.Runners.Reply.List.coder)
            ),
            or: GitHub.Failure.refusal
        )
    }
}

extension GitHubContracts1.Orgs.Actions.RunnerGroups.Runners.ReplaceOrgRunnerGroupIdRequest: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "orgs"
        \.org
        "actions/runner-groups"
        \.runnerGroupId
        "runners"
        HTTP.Body.json(GitHubContracts1.Orgs.Actions.RunnerGroups.Runners.Request.ReplaceOrgRunnerGroupIdRequest.self)
    }
}

extension GitHubContracts1.Orgs.Actions.RunnerGroups.Runners.ReplaceOrgRunnerGroupIdRunnerId: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "orgs"
        \.org
        "actions/runner-groups"
        \.runnerGroupId
        "runners"
        \.runnerId
    }
}

extension GitHubContracts1.Orgs.Actions.RunnerGroups.Runners.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "orgs"
        \.org
        "actions/runner-groups"
        \.runnerGroupId
        "runners"
        \.runnerId
    }
}

extension GitHubContracts1.Orgs.Actions.RunnerGroups.Runners {
    public enum Request {}
}

extension GitHubContracts1.Orgs.Actions.RunnerGroups.Runners.Request {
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

extension GitHubContracts1.Orgs.Actions.RunnerGroups.Runners.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReplaceOrgRunnerGroupIdRequest: Hashable, Sendable, JSON.Coded {
        public var runners: [Int64]

        public init(runners: [Int64]) {
            self.runners = runners
        }
    }
}

extension GitHubContracts1.Orgs.Actions.RunnerGroups.Runners {
    public enum Reply {}
}

extension GitHubContracts1.Orgs.Actions.RunnerGroups.Runners.Reply {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}

extension GitHubContracts1.Orgs.Actions.RunnerGroups.Runners.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var totalCount: Double
        public var runners: [GitHub.Runner]

        public init(totalCount: Double, runners: [GitHub.Runner]) {
            self.totalCount = totalCount
            self.runners = runners
        }
    }
}

extension GitHubContracts1.Orgs.Actions.RunnerGroups.Runners.Reply.ListHeaders {
    public static var names: [Swift.String] { ["Link"] }
    public static var lists: [Swift.String] { [] }
    public static var prefixes: [Swift.String] { [] }

    public init(values: Values, prefixed: [Swift.String: [Swift.String: Swift.String]]) {
        self.init(link: values.link)
    }

    public var values: Values { .init(link: link) }

    public var prefixed: [Swift.String: [Swift.String: Swift.String]] { [:] }
}

extension GitHubContracts1.Orgs.Actions.RunnerGroups.Runners.Reply.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Link")
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}
