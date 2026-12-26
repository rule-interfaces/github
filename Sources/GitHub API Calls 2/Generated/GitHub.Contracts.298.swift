public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_7
public import GitHub_Types

extension GitHub.Path.Repos.Item.Stargazers {
    public struct Count: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
    }
}

extension GitHub.Path.Repos.Item.Stargazers {
    public var count: GitHub.Path.Repos.Item.Stargazers.Count { .init(contract: contract, owner: owner, repo: repo) }
}

extension GitHub.Path.Repos.Item.Stargazers.Count {
    public func get() async throws(GitHub.Failure) -> GitHubContracts7.Repos.Stargazers.Count.Reply.Get { try await self.contract.repos.stargazers.count.get(owner: self.owner, repo: self.repo) }
}
