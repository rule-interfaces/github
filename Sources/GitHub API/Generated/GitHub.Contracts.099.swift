public import GitHub
public import GitHub_API_Calls_1
public import GitHub_API_Calls_2
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_7
public import GitHub_Types

extension GitHub.Path.Repos.Item {
    public struct Release: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
        package let releaseId: Int64
    }
}

extension GitHub.Path.Repos.Item {
    public func release(_ releaseId: Int64) -> GitHub.Path.Repos.Item.Release { .init(contract: contract, owner: owner, repo: repo, releaseId: releaseId) }
}

extension GitHub.Path.Repos.Item.Release {
    public func get() async throws(GitHub.Failure) -> GitHub.Release { try await self.contract.repos.releases.get(owner: self.owner, repo: self.repo, releaseId: self.releaseId) }

    public func update(
        tagName: Swift.String? = nil,
        targetCommitish: Swift.String? = nil,
        name: Swift.String? = nil,
        body: Swift.String? = nil,
        draft: Bool? = nil,
        prerelease: Bool? = nil,
        makeLatest: GitHubContracts7.Repos.Releases.Request.Update.MakeLatest? = nil,
        discussionCategoryName: Swift.String? = nil
    ) async throws(GitHub.Failure) -> GitHub.Release {
        try await self.contract.repos.releases.update(
            owner: self.owner,
            repo: self.repo,
            releaseId: self.releaseId,
            GitHubContracts7.Repos.Releases.Request.Update(
                tagName: tagName,
                targetCommitish: targetCommitish,
                name: name,
                body: body,
                draft: draft,
                prerelease: prerelease,
                makeLatest: makeLatest,
                discussionCategoryName: discussionCategoryName
            )
        )
    }

    public func delete() async throws(GitHub.Failure) { try await self.contract.repos.releases.delete(owner: self.owner, repo: self.repo, releaseId: self.releaseId) }
}
