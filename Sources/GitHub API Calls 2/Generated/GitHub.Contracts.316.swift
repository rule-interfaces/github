public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_7
public import GitHub_Types
public import GitHub_Types_2

extension GitHub.Path.Repos.Item.Traffic {
    public struct Clones: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
    }
}

extension GitHub.Path.Repos.Item.Traffic {
    public var clones: GitHub.Path.Repos.Item.Traffic.Clones { .init(contract: contract, owner: owner, repo: repo) }
}

extension GitHub.Path.Repos.Item.Traffic.Clones {
    public func get(per: GitHubContracts7.Repos.Traffic.Clones.Request.GetQuery.Per? = nil) async throws(GitHub.Failure) -> GitHub.CloneTraffic {
        try await self.contract.repos.traffic.clones.get(owner: self.owner, repo: self.repo, GitHubContracts7.Repos.Traffic.Clones.Request.GetQuery(per: per))
    }
}
