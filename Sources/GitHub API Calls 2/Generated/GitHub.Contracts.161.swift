public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_5
public import GitHub_Types

extension GitHub.Path.Repos.Item.Codespaces {
    public struct New: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
    }
}

extension GitHub.Path.Repos.Item.Codespaces {
    public var new: GitHub.Path.Repos.Item.Codespaces.New { .init(contract: contract, owner: owner, repo: repo) }
}

extension GitHub.Path.Repos.Item.Codespaces.New {
    public func get(ref: Swift.String? = nil, clientIp: Swift.String? = nil) async throws(GitHub.Failure) -> GitHubContracts5.Repos.Codespaces.New.Reply.Get {
        try await self.contract.repos.codespaces.new.get(owner: self.owner, repo: self.repo, GitHubContracts5.Repos.Codespaces.New.Request.GetQuery(ref: ref, clientIp: clientIp))
    }
}
