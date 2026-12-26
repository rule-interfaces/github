public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_5
public import GitHub_Types

extension GitHub.Path.Repos.Item {
    public struct Environments: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
    }
}

extension GitHub.Path.Repos.Item {
    public var environments: GitHub.Path.Repos.Item.Environments { .init(contract: contract, owner: owner, repo: repo) }
}

extension GitHub.Path.Repos.Item.Environments {
    public func list(perPage: Int64? = nil, page: Int64? = nil) async throws(GitHub.Failure) -> GitHubContracts5.Repos.Environments.Reply.List {
        try await self.contract.repos.environments.list(owner: self.owner, repo: self.repo, GitHubContracts5.Repos.Environments.Request.ListQuery(perPage: perPage, page: page))
    }
}
