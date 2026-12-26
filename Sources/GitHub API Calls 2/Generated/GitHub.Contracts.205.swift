public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_5
public import GitHub_Types
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path.Repos.Item {
    public struct Deployments: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
    }
}

extension GitHub.Path.Repos.Item {
    public var deployments: GitHub.Path.Repos.Item.Deployments { .init(contract: contract, owner: owner, repo: repo) }
}

extension GitHub.Path.Repos.Item.Deployments {
    public func list(
        sha: Swift.String? = nil,
        ref: Swift.String? = nil,
        task: Swift.String? = nil,
        environment: Swift.String? = nil,
        perPage: Int64? = nil,
        page: Int64? = nil
    ) async throws(GitHub.Failure) -> [GitHub.Deployment] {
        try await self.contract.repos.deployments.list(
            owner: self.owner,
            repo: self.repo,
            GitHubContracts5.Repos.Deployments.Request.ListQuery(sha: sha, ref: ref, task: task, environment: environment, perPage: perPage, page: page)
        ).body
    }

    public func create(
        ref: Swift.String,
        task: Swift.String? = nil,
        autoMerge: Bool? = nil,
        requiredContexts: [Swift.String]? = nil,
        payload: GitHubContracts5.Repos.Deployments.Request.Create.Payload? = nil,
        environment: Swift.String? = nil,
        description: Swift.String? = nil,
        transientEnvironment: Bool? = nil,
        productionEnvironment: Bool? = nil
    ) async throws(GitHub.Failure) -> GitHubContracts5.Repos.Deployments.Reply.CreateReply {
        try await self.contract.repos.deployments.create(
            owner: self.owner,
            repo: self.repo,
            GitHubContracts5.Repos.Deployments.Request.Create(
                ref: ref,
                task: task,
                autoMerge: autoMerge,
                requiredContexts: requiredContexts,
                payload: payload,
                environment: environment,
                description: description,
                transientEnvironment: transientEnvironment,
                productionEnvironment: productionEnvironment
            )
        ).body
    }

    public func listReply(
        sha: Swift.String? = nil,
        ref: Swift.String? = nil,
        task: Swift.String? = nil,
        environment: Swift.String? = nil,
        perPage: Int64? = nil,
        page: Int64? = nil
    ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts5.Repos.Deployments.Reply.ListHeaders, [GitHub.Deployment]> {
        try await self.contract.repos.deployments.list(
            owner: self.owner,
            repo: self.repo,
            GitHubContracts5.Repos.Deployments.Request.ListQuery(sha: sha, ref: ref, task: task, environment: environment, perPage: perPage, page: page)
        )
    }

    public func createReply(
        ref: Swift.String,
        task: Swift.String? = nil,
        autoMerge: Bool? = nil,
        requiredContexts: [Swift.String]? = nil,
        payload: GitHubContracts5.Repos.Deployments.Request.Create.Payload? = nil,
        environment: Swift.String? = nil,
        description: Swift.String? = nil,
        transientEnvironment: Bool? = nil,
        productionEnvironment: Bool? = nil
    ) async throws(GitHub.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, GitHubContracts5.Repos.Deployments.Reply.CreateReply> {
        try await self.contract.repos.deployments.create(
            owner: self.owner,
            repo: self.repo,
            GitHubContracts5.Repos.Deployments.Request.Create(
                ref: ref,
                task: task,
                autoMerge: autoMerge,
                requiredContexts: requiredContexts,
                payload: payload,
                environment: environment,
                description: description,
                transientEnvironment: transientEnvironment,
                productionEnvironment: productionEnvironment
            )
        )
    }
}
