public import GitHub
public import GitHub_API_Calls_1
public import GitHub_API_Calls_2
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_7
public import GitHub_Types
public import GitHub_Types_2

extension GitHub.Path.Repos.Item.Traffic {
    public struct Views: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
    }
}

extension GitHub.Path.Repos.Item.Traffic {
    public var views: GitHub.Path.Repos.Item.Traffic.Views { .init(contract: contract, owner: owner, repo: repo) }
}

extension GitHub.Path.Repos.Item.Traffic.Views {
    public func get(per: GitHubContracts7.Repos.Traffic.Views.Request.GetQuery.Per? = nil) async throws(GitHub.Failure) -> GitHub.ViewTraffic {
        try await self.contract.repos.traffic.views.get(owner: self.owner, repo: self.repo, GitHubContracts7.Repos.Traffic.Views.Request.GetQuery(per: per))
    }
}
