public import GitHub
public import GitHub_API_Calls_1
public import GitHub_API_Calls_2
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_5
public import GitHub_Types
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path.Repos.Item.Deployment {
    public struct Statuses: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
        package let deploymentId: Int64
    }
}

extension GitHub.Path.Repos.Item.Deployment {
    public var statuses: GitHub.Path.Repos.Item.Deployment.Statuses { .init(contract: contract, owner: owner, repo: repo, deploymentId: deploymentId) }
}

extension GitHub.Path.Repos.Item.Deployment.Statuses {
    public func list(perPage: Int64? = nil, page: Int64? = nil) async throws(GitHub.Failure) -> [GitHub.DeploymentStatus] {
        try await self.contract.repos.deployments.statuses.list(
            owner: self.owner,
            repo: self.repo,
            deploymentId: self.deploymentId,
            GitHubContracts5.Repos.Deployments.Statuses.Request.ListQuery(perPage: perPage, page: page)
        ).body
    }

    public func create(
        state: GitHubContracts5.Repos.Deployments.Statuses.Request.Create.State,
        targetUrl: Swift.String? = nil,
        logUrl: Swift.String? = nil,
        description: Swift.String? = nil,
        environment: Swift.String? = nil,
        environmentUrl: Swift.String? = nil,
        autoInactive: Bool? = nil
    ) async throws(GitHub.Failure) -> GitHub.DeploymentStatus {
        try await self.contract.repos.deployments.statuses.create(
            owner: self.owner,
            repo: self.repo,
            deploymentId: self.deploymentId,
            GitHubContracts5.Repos.Deployments.Statuses.Request.Create(
                state: state,
                targetUrl: targetUrl,
                logUrl: logUrl,
                description: description,
                environment: environment,
                environmentUrl: environmentUrl,
                autoInactive: autoInactive
            )
        ).body
    }

    public func listReply(
        perPage: Int64? = nil,
        page: Int64? = nil
    ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts5.Repos.Deployments.Statuses.Reply.ListHeaders, [GitHub.DeploymentStatus]> {
        try await self.contract.repos.deployments.statuses.list(
            owner: self.owner,
            repo: self.repo,
            deploymentId: self.deploymentId,
            GitHubContracts5.Repos.Deployments.Statuses.Request.ListQuery(perPage: perPage, page: page)
        )
    }

    public func createReply(
        state: GitHubContracts5.Repos.Deployments.Statuses.Request.Create.State,
        targetUrl: Swift.String? = nil,
        logUrl: Swift.String? = nil,
        description: Swift.String? = nil,
        environment: Swift.String? = nil,
        environmentUrl: Swift.String? = nil,
        autoInactive: Bool? = nil
    ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts5.Repos.Deployments.Statuses.Reply.CreateHeaders, GitHub.DeploymentStatus> {
        try await self.contract.repos.deployments.statuses.create(
            owner: self.owner,
            repo: self.repo,
            deploymentId: self.deploymentId,
            GitHubContracts5.Repos.Deployments.Statuses.Request.Create(
                state: state,
                targetUrl: targetUrl,
                logUrl: logUrl,
                description: description,
                environment: environment,
                environmentUrl: environmentUrl,
                autoInactive: autoInactive
            )
        )
    }
}
