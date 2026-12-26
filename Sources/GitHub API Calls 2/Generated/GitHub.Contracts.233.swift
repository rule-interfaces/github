public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_6
public import GitHub_Types
public import GitHub_Types_1

extension GitHub.Path.Repos.Item {
    public struct InteractionLimits: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
    }
}

extension GitHub.Path.Repos.Item {
    public var interactionLimits: GitHub.Path.Repos.Item.InteractionLimits { .init(contract: contract, owner: owner, repo: repo) }
}

extension GitHub.Path.Repos.Item.InteractionLimits {
    public func get() async throws(GitHub.Failure) -> GitHubContracts6.Repos.InteractionLimits.Reply.Get { try await self.contract.repos.interactionLimits.get(owner: self.owner, repo: self.repo) }

    public func replace(
        limit: GitHubContracts6.Repos.InteractionLimits.Request.Replace.Limit,
        expiry: GitHubContracts6.Repos.InteractionLimits.Request.Replace.Expiry? = nil
    ) async throws(GitHub.Failure) -> GitHub.InteractionLimitResponse {
        try await self.contract.repos.interactionLimits.replace(owner: self.owner, repo: self.repo, GitHubContracts6.Repos.InteractionLimits.Request.Replace(limit: limit, expiry: expiry))
    }

    public func delete() async throws(GitHub.Failure) { try await self.contract.repos.interactionLimits.delete(owner: self.owner, repo: self.repo) }
}
