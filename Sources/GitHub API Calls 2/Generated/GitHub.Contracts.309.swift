public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
import GitHub_API_Contracts_7
public import GitHub_Types
public import GitHub_Types_1

extension GitHub.Path.Repos.Item {
    public struct Subscription: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
    }
}

extension GitHub.Path.Repos.Item {
    public var subscription: GitHub.Path.Repos.Item.Subscription { .init(contract: contract, owner: owner, repo: repo) }
}

extension GitHub.Path.Repos.Item.Subscription {
    public func get() async throws(GitHub.Failure) -> GitHub.RepositorySubscription { try await self.contract.repos.subscription.get(owner: self.owner, repo: self.repo) }

    public func replace(subscribed: Bool? = nil, ignored: Bool? = nil) async throws(GitHub.Failure) -> GitHub.RepositorySubscription {
        try await self.contract.repos.subscription.replace(owner: self.owner, repo: self.repo, GitHubContracts7.Repos.Subscription.Request.Replace(subscribed: subscribed, ignored: ignored))
    }

    public func delete() async throws(GitHub.Failure) { try await self.contract.repos.subscription.delete(owner: self.owner, repo: self.repo) }
}
