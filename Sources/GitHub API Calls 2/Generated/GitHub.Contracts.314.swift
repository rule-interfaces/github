public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
import GitHub_API_Contracts_7
public import GitHub_Types
public import GitHub_Types_2

extension GitHub.Path.Repos.Item {
    public struct Topics: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
    }
}

extension GitHub.Path.Repos.Item {
    public var topics: GitHub.Path.Repos.Item.Topics { .init(contract: contract, owner: owner, repo: repo) }
}

extension GitHub.Path.Repos.Item.Topics {
    public func get(page: Int64? = nil, perPage: Int64? = nil) async throws(GitHub.Failure) -> GitHub.Topic {
        try await self.contract.repos.topics.get(owner: self.owner, repo: self.repo, GitHubContracts7.Repos.Topics.Request.GetQuery(page: page, perPage: perPage))
    }

    public func replace(names: [Swift.String]) async throws(GitHub.Failure) -> GitHub.Topic {
        try await self.contract.repos.topics.replace(owner: self.owner, repo: self.repo, GitHubContracts7.Repos.Topics.Request.Replace(names: names))
    }
}
