public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
import GitHub_API_Contracts_7
public import GitHub_Types
public import GitHub_Types_1

extension GitHub.Path.Repos.Item.Traffic.Popular {
    public struct Paths: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
    }
}

extension GitHub.Path.Repos.Item.Traffic.Popular {
    public var paths: GitHub.Path.Repos.Item.Traffic.Popular.Paths { .init(contract: contract, owner: owner, repo: repo) }
}

extension GitHub.Path.Repos.Item.Traffic.Popular.Paths {
    public func list() async throws(GitHub.Failure) -> [GitHub.ContentTraffic] { try await self.contract.repos.traffic.popular.paths.list(owner: self.owner, repo: self.repo) }
}
