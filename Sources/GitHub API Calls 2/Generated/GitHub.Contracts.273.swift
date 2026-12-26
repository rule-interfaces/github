public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
import GitHub_API_Contracts_7
public import GitHub_Types
public import GitHub_Types_1

extension GitHub.Path.Repos.Item.Releases {
    public struct GenerateNotes: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
    }
}

extension GitHub.Path.Repos.Item.Releases {
    public var generateNotes: GitHub.Path.Repos.Item.Releases.GenerateNotes { .init(contract: contract, owner: owner, repo: repo) }
}

extension GitHub.Path.Repos.Item.Releases.GenerateNotes {
    public func create(
        tagName: Swift.String,
        targetCommitish: Swift.String? = nil,
        previousTagName: Swift.String? = nil,
        configurationFilePath: Swift.String? = nil
    ) async throws(GitHub.Failure) -> GitHub.ReleaseNotesContent {
        try await self.contract.repos.releases.generateNotes.create(
            owner: self.owner,
            repo: self.repo,
            GitHubContracts7.Repos.Releases.GenerateNotes.Request.Create(
                tagName: tagName,
                targetCommitish: targetCommitish,
                previousTagName: previousTagName,
                configurationFilePath: configurationFilePath
            )
        )
    }
}
