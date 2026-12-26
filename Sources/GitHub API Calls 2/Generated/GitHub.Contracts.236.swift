public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_6
public import GitHub_Types

extension GitHub.Path.Repos.Item.InteractionLimits.Pulls {
    public struct CreationCap: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
    }
}

extension GitHub.Path.Repos.Item.InteractionLimits.Pulls {
    public var creationCap: GitHub.Path.Repos.Item.InteractionLimits.Pulls.CreationCap { .init(contract: contract, owner: owner, repo: repo) }
}

extension GitHub.Path.Repos.Item.InteractionLimits.Pulls.CreationCap {
    public func get() async throws(GitHub.Failure) -> GitHubContracts6.Repos.InteractionLimits.Pulls.CreationCap.Reply.Get {
        try await self.contract.repos.interactionLimits.pulls.creationCap.get(owner: self.owner, repo: self.repo)
    }

    public func update(
        enabled: Bool,
        maxOpenPullRequests: Int64? = nil,
        includeDrafts: Bool? = nil
    ) async throws(GitHub.Failure) -> GitHubContracts6.Repos.InteractionLimits.Pulls.CreationCap.Reply.Update {
        try await self.contract.repos.interactionLimits.pulls.creationCap.update(
            owner: self.owner,
            repo: self.repo,
            GitHubContracts6.Repos.InteractionLimits.Pulls.CreationCap.Request.Update(enabled: enabled, maxOpenPullRequests: maxOpenPullRequests, includeDrafts: includeDrafts)
        )
    }
}
