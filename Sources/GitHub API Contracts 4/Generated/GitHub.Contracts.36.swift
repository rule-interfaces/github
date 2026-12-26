public import Form
public import Form_Macros
public import GitHub
public import GitHub_Types
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension GitHubContracts4.Repos.Actions.Runs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Attempts: Attempts.Interface, Sendable {
        public protocol Interface {
            var jobs: GitHubContracts4.Repos.Actions.Runs.Attempts.Jobs { get }
            var logs: GitHubContracts4.Repos.Actions.Runs.Attempts.Logs { get }
            func get(
                owner: Swift.String,
                repo: Swift.String,
                runId: Int64,
                attemptNumber: Int64,
                _ query: GitHubContracts4.Repos.Actions.Runs.Attempts.Request.GetQuery
            ) async throws(GitHub.Failure) -> GitHub.WorkflowRun
        }
    }
}

extension GitHubContracts4.Repos.Actions.Runs.Attempts: HTTP.Interface {}

extension GitHubContracts4.Repos.Actions.Runs.Attempts.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "repos"
        \.owner
        \.repo
        "actions/runs"
        \.runId
        "attempts"
        \.attemptNumber
        HTTP.Query.form(GitHubContracts4.Repos.Actions.Runs.Attempts.Request.GetQuery.self)
    }
}

extension GitHubContracts4.Repos.Actions.Runs.Attempts {
    public enum Request {}
}

extension GitHubContracts4.Repos.Actions.Runs.Attempts.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var excludePullRequests: Bool?

        public init(excludePullRequests: Bool? = nil) {
            self.excludePullRequests = excludePullRequests
        }
    }
}
