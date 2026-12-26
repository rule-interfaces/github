public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_6
public import GitHub_Types
public import GitHub_Types_2

extension GitHub.Path.Repos.Item {
    public struct Pages: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
    }
}

extension GitHub.Path.Repos.Item {
    public var pages: GitHub.Path.Repos.Item.Pages { .init(contract: contract, owner: owner, repo: repo) }
}

extension GitHub.Path.Repos.Item.Pages {
    public func get() async throws(GitHub.Failure) -> GitHub.Page { try await self.contract.repos.pages.get(owner: self.owner, repo: self.repo) }

    public func create(
        buildType: GitHubContracts6.Repos.Pages.Request.Create.BuildType? = nil,
        source: GitHubContracts6.Repos.Pages.Request.Create.Source? = nil
    ) async throws(GitHub.Failure) -> GitHub.Page {
        try await self.contract.repos.pages.create(owner: self.owner, repo: self.repo, GitHubContracts6.Repos.Pages.Request.Create(buildType: buildType, source: source))
    }

    public func replace(
        cname: Swift.String? = nil,
        httpsEnforced: Bool? = nil,
        buildType: GitHubContracts6.Repos.Pages.Request.Replace.BuildType? = nil,
        source: GitHubContracts6.Repos.Pages.Request.Replace.Source? = nil
    ) async throws(GitHub.Failure) {
        try await self.contract.repos.pages.replace(
            owner: self.owner,
            repo: self.repo,
            GitHubContracts6.Repos.Pages.Request.Replace(cname: cname, httpsEnforced: httpsEnforced, buildType: buildType, source: source)
        )
    }

    public func delete() async throws(GitHub.Failure) { try await self.contract.repos.pages.delete(owner: self.owner, repo: self.repo) }
}
