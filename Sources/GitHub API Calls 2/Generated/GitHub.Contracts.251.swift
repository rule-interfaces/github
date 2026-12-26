public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
import GitHub_API_Contracts_6
public import GitHub_Types
public import GitHub_Types_2

extension GitHub.Path.Repos.Item {
    public struct License: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
    }
}

extension GitHub.Path.Repos.Item {
    public var license: GitHub.Path.Repos.Item.License { .init(contract: contract, owner: owner, repo: repo) }
}

extension GitHub.Path.Repos.Item.License {
    public func get(ref: Swift.String? = nil) async throws(GitHub.Failure) -> GitHub.LicenseContent {
        try await self.contract.repos.license.get(owner: self.owner, repo: self.repo, GitHubContracts6.Repos.License.Request.GetQuery(ref: ref))
    }
}
