public import GitHub
public import GitHub_Types
public import GitHub_Types_1
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension GitHubContracts4.Repos.Actions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Jobs: Jobs.Interface, Sendable {
        public protocol Interface {
            var logs: GitHubContracts4.Repos.Actions.Jobs.Logs { get }
            var steps: GitHubContracts4.Repos.Actions.Jobs.Steps { get }
            func get(owner: Swift.String, repo: Swift.String, jobId: Int64) async throws(GitHub.Failure) -> GitHub.Job
            func rerun(owner: Swift.String, repo: Swift.String, jobId: Int64, _ request: GitHubContracts4.Repos.Actions.Jobs.Request.Rerun) async throws(GitHub.Failure)
        }
    }
}

extension GitHubContracts4.Repos.Actions.Jobs: HTTP.Interface {}

extension GitHubContracts4.Repos.Actions.Jobs.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "repos"
        \.owner
        \.repo
        "actions/jobs"
        \.jobId
    }
}

extension GitHubContracts4.Repos.Actions.Jobs.Rerun: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "repos"
        \.owner
        \.repo
        "actions/jobs"
        \.jobId
        "rerun"
        HTTP.Body.json(GitHubContracts4.Repos.Actions.Jobs.Request.Rerun.self)
    }
}

extension GitHubContracts4.Repos.Actions.Jobs {
    public enum Request {}
}

extension GitHubContracts4.Repos.Actions.Jobs.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Rerun: Hashable, Sendable, JSON.Coded {
        public var enableDebugLogging: Bool?
        public var enableDebugger: Bool?

        public init(enableDebugLogging: Bool? = nil, enableDebugger: Bool? = nil) {
            self.enableDebugLogging = enableDebugLogging
            self.enableDebugger = enableDebugger
        }
    }
}
