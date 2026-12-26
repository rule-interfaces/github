public import GitHub
public import GitHub_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension GitHubContracts4.Repos.Actions.Runs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct PendingDeployments: PendingDeployments.Interface, Sendable {
        public protocol Interface {
            func list(owner: Swift.String, repo: Swift.String, runId: Int64) async throws(GitHub.Failure) -> [GitHub.PendingDeployment]
            func create(
                owner: Swift.String,
                repo: Swift.String,
                runId: Int64,
                _ request: GitHubContracts4.Repos.Actions.Runs.PendingDeployments.Request.Create
            ) async throws(GitHub.Failure) -> [GitHub.Deployment]
        }
    }
}

extension GitHubContracts4.Repos.Actions.Runs.PendingDeployments: HTTP.Interface {}

extension GitHubContracts4.Repos.Actions.Runs.PendingDeployments.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "repos"
        \.owner
        \.repo
        "actions/runs"
        \.runId
        "pending_deployments"
    }
}

extension GitHubContracts4.Repos.Actions.Runs.PendingDeployments.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "repos"
        \.owner
        \.repo
        "actions/runs"
        \.runId
        "pending_deployments"
        HTTP.Body.json(GitHubContracts4.Repos.Actions.Runs.PendingDeployments.Request.Create.self)
    }
}

extension GitHubContracts4.Repos.Actions.Runs.PendingDeployments {
    public enum Request {}
}

extension GitHubContracts4.Repos.Actions.Runs.PendingDeployments.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var environmentIds: [Int64]
        public var state: GitHubContracts4.Repos.Actions.Runs.PendingDeployments.Request.Create.State
        public var comment: Swift.String

        public init(environmentIds: [Int64], state: GitHubContracts4.Repos.Actions.Runs.PendingDeployments.Request.Create.State, comment: Swift.String) {
            self.environmentIds = environmentIds
            self.state = state
            self.comment = comment
        }
    }
}

extension GitHubContracts4.Repos.Actions.Runs.PendingDeployments.Request.Create.State {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "approved": .approved
            case "rejected": .rejected
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .approved: "approved"
        case .rejected: "rejected"
        case .other(let value): value
        }
    }
}

extension GitHubContracts4.Repos.Actions.Runs.PendingDeployments.Request.Create {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case approved
        case rejected
        case other(Swift.String)
    }
}
