public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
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
public import IETF_RFC_3339
public import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension GitHubContracts4.Repos.Actions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Runs: Runs.Interface, Sendable {
        public protocol Interface {
            var approvals: GitHubContracts4.Repos.Actions.Runs.Approvals { get }
            var artifacts: GitHubContracts4.Repos.Actions.Runs.Artifacts { get }
            var attempts: GitHubContracts4.Repos.Actions.Runs.Attempts { get }
            var concurrencyGroups: GitHubContracts4.Repos.Actions.Runs.ConcurrencyGroups { get }
            var jobs: GitHubContracts4.Repos.Actions.Runs.Jobs { get }
            var logs: GitHubContracts4.Repos.Actions.Runs.Logs { get }
            var pendingDeployments: GitHubContracts4.Repos.Actions.Runs.PendingDeployments { get }
            var timing: GitHubContracts4.Repos.Actions.Runs.Timing { get }
            func list(
                owner: Swift.String,
                repo: Swift.String,
                _ query: GitHubContracts4.Repos.Actions.Runs.Request.ListQuery
            ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts4.Repos.Actions.Runs.Reply.ListHeaders, GitHubContracts4.Repos.Actions.Runs.Reply.List>
            func get(owner: Swift.String, repo: Swift.String, runId: Int64, _ query: GitHubContracts4.Repos.Actions.Runs.Request.GetQuery) async throws(GitHub.Failure) -> GitHub.WorkflowRun
            func delete(owner: Swift.String, repo: Swift.String, runId: Int64) async throws(GitHub.Failure)
            func approve(owner: Swift.String, repo: Swift.String, runId: Int64) async throws(GitHub.Failure)
            func cancel(owner: Swift.String, repo: Swift.String, runId: Int64) async throws(GitHub.Failure)
            func deploymentProtectionRule(
                owner: Swift.String,
                repo: Swift.String,
                runId: Int64,
                _ request: GitHubContracts4.Repos.Actions.Runs.Request.DeploymentProtectionRuleBody
            ) async throws(GitHub.Failure)
            func forceCancel(owner: Swift.String, repo: Swift.String, runId: Int64) async throws(GitHub.Failure)
            func rerun(owner: Swift.String, repo: Swift.String, runId: Int64, _ request: GitHubContracts4.Repos.Actions.Runs.Request.Rerun) async throws(GitHub.Failure)
            func rerunFailedJobs(owner: Swift.String, repo: Swift.String, runId: Int64, _ request: GitHubContracts4.Repos.Actions.Runs.Request.RerunFailedJobs) async throws(GitHub.Failure)
        }
    }
}

extension GitHubContracts4.Repos.Actions.Runs: HTTP.Interface {}

extension GitHubContracts4.Repos.Actions.Runs.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "repos"
        \.owner
        \.repo
        "actions/runs"
        HTTP.Query.form(GitHubContracts4.Repos.Actions.Runs.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, GitHubContracts4.Repos.Actions.Runs.Reply.ListHeaders>, HTTP.Reply.JSON<GitHubContracts4.Repos.Actions.Runs.Reply.List.Codec>>,
            GitHub.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(GitHubContracts4.Repos.Actions.Runs.Reply.ListHeaders.self), HTTP.Reply.JSON(GitHubContracts4.Repos.Actions.Runs.Reply.List.coder)),
            or: GitHub.Failure.refusal
        )
    }
}

extension GitHubContracts4.Repos.Actions.Runs.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "repos"
        \.owner
        \.repo
        "actions/runs"
        \.runId
        HTTP.Query.form(GitHubContracts4.Repos.Actions.Runs.Request.GetQuery.self)
    }
}

extension GitHubContracts4.Repos.Actions.Runs.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "repos"
        \.owner
        \.repo
        "actions/runs"
        \.runId
    }
}

extension GitHubContracts4.Repos.Actions.Runs.Approve: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "repos"
        \.owner
        \.repo
        "actions/runs"
        \.runId
        "approve"
    }
}

extension GitHubContracts4.Repos.Actions.Runs.Cancel: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "repos"
        \.owner
        \.repo
        "actions/runs"
        \.runId
        "cancel"
    }
}

extension GitHubContracts4.Repos.Actions.Runs.DeploymentProtectionRule: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "repos"
        \.owner
        \.repo
        "actions/runs"
        \.runId
        "deployment_protection_rule"
        HTTP.Body.json(GitHubContracts4.Repos.Actions.Runs.Request.DeploymentProtectionRuleBody.self)
    }
}

extension GitHubContracts4.Repos.Actions.Runs.ForceCancel: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "repos"
        \.owner
        \.repo
        "actions/runs"
        \.runId
        "force-cancel"
    }
}

extension GitHubContracts4.Repos.Actions.Runs.Rerun: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "repos"
        \.owner
        \.repo
        "actions/runs"
        \.runId
        "rerun"
        HTTP.Body.json(GitHubContracts4.Repos.Actions.Runs.Request.Rerun.self)
    }
}

extension GitHubContracts4.Repos.Actions.Runs.RerunFailedJobs: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "repos"
        \.owner
        \.repo
        "actions/runs"
        \.runId
        "rerun-failed-jobs"
        HTTP.Body.json(GitHubContracts4.Repos.Actions.Runs.Request.RerunFailedJobs.self)
    }
}

extension GitHubContracts4.Repos.Actions.Runs {
    public enum Request {}
}

extension GitHubContracts4.Repos.Actions.Runs.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var actor: Swift.String?
        public var branch: Swift.String?
        public var event: Swift.String?
        public var status: GitHubContracts4.Repos.Actions.Runs.Request.ListQuery.Status?
        public var perPage: Int64?
        public var page: Int64?
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var excludePullRequests: Bool?
        public var checkSuiteId: Int64?
        public var headSha: Swift.String?

        public init(
            actor: Swift.String? = nil,
            branch: Swift.String? = nil,
            event: Swift.String? = nil,
            status: GitHubContracts4.Repos.Actions.Runs.Request.ListQuery.Status? = nil,
            perPage: Int64? = nil,
            page: Int64? = nil,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            excludePullRequests: Bool? = nil,
            checkSuiteId: Int64? = nil,
            headSha: Swift.String? = nil
        ) {
            self.actor = actor
            self.branch = branch
            self.event = event
            self.status = status
            self.perPage = perPage
            self.page = page
            self.created = created
            self.excludePullRequests = excludePullRequests
            self.checkSuiteId = checkSuiteId
            self.headSha = headSha
        }
    }
}

extension GitHubContracts4.Repos.Actions.Runs.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var excludePullRequests: Bool?

        public init(excludePullRequests: Bool? = nil) {
            self.excludePullRequests = excludePullRequests
        }
    }
}

extension GitHubContracts4.Repos.Actions.Runs.Request {
    public enum DeploymentProtectionRuleBody: Hashable, Sendable, JSON.Coded {
        indirect case reviewCustomGatesCommentRequired(GitHub.ReviewCustomGatesCommentRequired)
        indirect case reviewCustomGatesStateRequired(GitHub.ReviewCustomGatesStateRequired)
        case other(JSON)
    }
}

extension GitHubContracts4.Repos.Actions.Runs.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Rerun: Hashable, Sendable, JSON.Coded {
        public var enableDebugLogging: Bool?

        public init(enableDebugLogging: Bool? = nil) {
            self.enableDebugLogging = enableDebugLogging
        }
    }
}

extension GitHubContracts4.Repos.Actions.Runs.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RerunFailedJobs: Hashable, Sendable, JSON.Coded {
        public var enableDebugLogging: Bool?

        public init(enableDebugLogging: Bool? = nil) {
            self.enableDebugLogging = enableDebugLogging
        }
    }
}

extension GitHubContracts4.Repos.Actions.Runs {
    public enum Reply {}
}

extension GitHubContracts4.Repos.Actions.Runs.Reply {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}

extension GitHubContracts4.Repos.Actions.Runs.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var totalCount: Int64
        public var workflowRuns: [GitHub.WorkflowRun]

        public init(totalCount: Int64, workflowRuns: [GitHub.WorkflowRun]) {
            self.totalCount = totalCount
            self.workflowRuns = workflowRuns
        }
    }
}

extension GitHubContracts4.Repos.Actions.Runs.Request.ListQuery.Status {
    public var description: Swift.String { rawValue }
}

extension GitHubContracts4.Repos.Actions.Runs.Request.ListQuery {
    public enum Status: Swift.String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case completed
        case actionRequired = "action_required"
        case cancelled
        case failure
        case neutral
        case skipped
        case stale
        case success
        case timedOut = "timed_out"
        case inProgress = "in_progress"
        case queued
        case requested
        case waiting
        case pending
    }
}

extension GitHubContracts4.Repos.Actions.Runs.Reply.ListHeaders {
    public static var names: [Swift.String] { ["Link"] }
    public static var lists: [Swift.String] { [] }
    public static var prefixes: [Swift.String] { [] }

    public init(values: Values, prefixed: [Swift.String: [Swift.String: Swift.String]]) {
        self.init(link: values.link)
    }

    public var values: Values { .init(link: link) }

    public var prefixed: [Swift.String: [Swift.String: Swift.String]] { [:] }
}

extension GitHubContracts4.Repos.Actions.Runs.Reply.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Link")
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}

extension GitHubContracts4.Repos.Actions.Runs.Request.DeploymentProtectionRuleBody {
    public static var coder: GitHub.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && GitHub.has(json, ["environment_name", "comment"]) { return .reviewCustomGatesCommentRequired(try GitHub.ReviewCustomGatesCommentRequired.coder.parse(json: json)) }
                if json.isObject && GitHub.has(json, ["environment_name", "state"]) { return .reviewCustomGatesStateRequired(try GitHub.ReviewCustomGatesStateRequired.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .reviewCustomGatesCommentRequired(let value): try GitHub.ReviewCustomGatesCommentRequired.coder.json(value)
                case .reviewCustomGatesStateRequired(let value): try GitHub.ReviewCustomGatesStateRequired.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
