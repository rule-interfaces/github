public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
import GitHub_API_Contracts_6
public import GitHub_Types
public import GitHub_Types_2

extension GitHub.Path.Repos.Item.Pages.Builds {
    public struct Latest: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
    }
}

extension GitHub.Path.Repos.Item.Pages.Builds {
    public var latest: GitHub.Path.Repos.Item.Pages.Builds.Latest { .init(contract: contract, owner: owner, repo: repo) }
}

extension GitHub.Path.Repos.Item.Pages.Builds.Latest {
    public func get() async throws(GitHub.Failure) -> GitHub.PageBuild { try await self.contract.repos.pages.builds.latest.get(owner: self.owner, repo: self.repo) }
}
