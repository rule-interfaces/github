public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
import GitHub_API_Contracts_6
public import GitHub_Types
public import GitHub_Types_2

extension GitHub.Path.Repos.Item.Pages {
    public struct Build: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
        package let buildId: Int64
    }
}

extension GitHub.Path.Repos.Item.Pages {
    public func build(_ buildId: Int64) -> GitHub.Path.Repos.Item.Pages.Build { .init(contract: contract, owner: owner, repo: repo, buildId: buildId) }
}

extension GitHub.Path.Repos.Item.Pages.Build {
    public func get() async throws(GitHub.Failure) -> GitHub.PageBuild { try await self.contract.repos.pages.builds.get(owner: self.owner, repo: self.repo, buildId: self.buildId) }
}
