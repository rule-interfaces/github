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

extension GitHubContracts4.Repos.Actions.Permissions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ForkPrWorkflowsPrivateRepos: ForkPrWorkflowsPrivateRepos.Interface, Sendable {
        public protocol Interface {
            func get(owner: Swift.String, repo: Swift.String) async throws(GitHub.Failure) -> GitHub.ActionsForkPrWorkflowsPrivateRepos
            func replace(owner: Swift.String, repo: Swift.String, _ request: GitHubContracts4.Repos.Actions.Permissions.ForkPrWorkflowsPrivateRepos.Request.Replace) async throws(GitHub.Failure)
        }
    }
}

extension GitHubContracts4.Repos.Actions.Permissions.ForkPrWorkflowsPrivateRepos: HTTP.Interface {}

extension GitHubContracts4.Repos.Actions.Permissions.ForkPrWorkflowsPrivateRepos.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "repos"
        \.owner
        \.repo
        "actions/permissions/fork-pr-workflows-private-repos"
    }
}

extension GitHubContracts4.Repos.Actions.Permissions.ForkPrWorkflowsPrivateRepos.Replace: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "repos"
        \.owner
        \.repo
        "actions/permissions/fork-pr-workflows-private-repos"
        HTTP.Body.json(GitHubContracts4.Repos.Actions.Permissions.ForkPrWorkflowsPrivateRepos.Request.Replace.self)
    }
}

extension GitHubContracts4.Repos.Actions.Permissions.ForkPrWorkflowsPrivateRepos {
    public enum Request {}
}

extension GitHubContracts4.Repos.Actions.Permissions.ForkPrWorkflowsPrivateRepos.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var runWorkflowsFromForkPullRequests: Bool
        public var sendWriteTokensToWorkflows: Bool?
        public var sendSecretsAndVariables: Bool?
        public var requireApprovalForForkPrWorkflows: Bool?

        public init(runWorkflowsFromForkPullRequests: Bool, sendWriteTokensToWorkflows: Bool? = nil, sendSecretsAndVariables: Bool? = nil, requireApprovalForForkPrWorkflows: Bool? = nil) {
            self.runWorkflowsFromForkPullRequests = runWorkflowsFromForkPullRequests
            self.sendWriteTokensToWorkflows = sendWriteTokensToWorkflows
            self.sendSecretsAndVariables = sendSecretsAndVariables
            self.requireApprovalForForkPrWorkflows = requireApprovalForForkPrWorkflows
        }
    }
}
