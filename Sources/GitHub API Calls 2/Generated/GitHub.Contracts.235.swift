public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
import GitHub_API_Contracts_6
public import GitHub_Types
public import GitHub_Types_2

extension GitHub.Path.Repos.Item.InteractionLimits.Pulls {
    public struct BypassList: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
    }
}

extension GitHub.Path.Repos.Item.InteractionLimits.Pulls {
    public var bypassList: GitHub.Path.Repos.Item.InteractionLimits.Pulls.BypassList { .init(contract: contract, owner: owner, repo: repo) }
}

extension GitHub.Path.Repos.Item.InteractionLimits.Pulls.BypassList {
    public func list() async throws(GitHub.Failure) -> [GitHub.SimpleUser] { try await self.contract.repos.interactionLimits.pulls.bypassList.list(owner: self.owner, repo: self.repo) }

    public func replace(users: [Swift.String]) async throws(GitHub.Failure) {
        try await self.contract.repos.interactionLimits.pulls.bypassList.replace(
            owner: self.owner,
            repo: self.repo,
            GitHubContracts6.Repos.InteractionLimits.Pulls.BypassList.Request.Replace(users: users)
        )
    }

    public func delete(users: [Swift.String]) async throws(GitHub.Failure) {
        try await self.contract.repos.interactionLimits.pulls.bypassList.delete(
            owner: self.owner,
            repo: self.repo,
            GitHubContracts6.Repos.InteractionLimits.Pulls.BypassList.Request.Delete(users: users)
        )
    }
}
