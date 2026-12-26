public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
import GitHub_API_Contracts_7
public import GitHub_Types
public import GitHub_Types_1

extension GitHub.Path.Repos.Item.Traffic.Popular {
    public struct Referrers: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
    }
}

extension GitHub.Path.Repos.Item.Traffic.Popular {
    public var referrers: GitHub.Path.Repos.Item.Traffic.Popular.Referrers { .init(contract: contract, owner: owner, repo: repo) }
}

extension GitHub.Path.Repos.Item.Traffic.Popular.Referrers {
    public func list() async throws(GitHub.Failure) -> [GitHub.ReferrerTraffic] { try await self.contract.repos.traffic.popular.referrers.list(owner: self.owner, repo: self.repo) }
}
