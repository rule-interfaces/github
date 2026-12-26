public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_7
public import GitHub_Types
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path.Repos.Item {
    public struct Releases: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
    }
}

extension GitHub.Path.Repos.Item {
    public var releases: GitHub.Path.Repos.Item.Releases { .init(contract: contract, owner: owner, repo: repo) }
}

extension GitHub.Path.Repos.Item.Releases {
    public func list(perPage: Int64? = nil, page: Int64? = nil) async throws(GitHub.Failure) -> [GitHub.Release] {
        try await self.contract.repos.releases.list(owner: self.owner, repo: self.repo, GitHubContracts7.Repos.Releases.Request.ListQuery(perPage: perPage, page: page)).body
    }

    public func create(
        tagName: Swift.String,
        targetCommitish: Swift.String? = nil,
        name: Swift.String? = nil,
        body: Swift.String? = nil,
        draft: Bool? = nil,
        prerelease: Bool? = nil,
        discussionCategoryName: Swift.String? = nil,
        generateReleaseNotes: Bool? = nil,
        makeLatest: GitHubContracts7.Repos.Releases.Request.Create.MakeLatest? = nil
    ) async throws(GitHub.Failure) -> GitHub.Release {
        try await self.contract.repos.releases.create(
            owner: self.owner,
            repo: self.repo,
            GitHubContracts7.Repos.Releases.Request.Create(
                tagName: tagName,
                targetCommitish: targetCommitish,
                name: name,
                body: body,
                draft: draft,
                prerelease: prerelease,
                discussionCategoryName: discussionCategoryName,
                generateReleaseNotes: generateReleaseNotes,
                makeLatest: makeLatest
            )
        ).body
    }

    public func listReply(perPage: Int64? = nil, page: Int64? = nil) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts7.Repos.Releases.Reply.ListHeaders, [GitHub.Release]> {
        try await self.contract.repos.releases.list(owner: self.owner, repo: self.repo, GitHubContracts7.Repos.Releases.Request.ListQuery(perPage: perPage, page: page))
    }

    public func createReply(
        tagName: Swift.String,
        targetCommitish: Swift.String? = nil,
        name: Swift.String? = nil,
        body: Swift.String? = nil,
        draft: Bool? = nil,
        prerelease: Bool? = nil,
        discussionCategoryName: Swift.String? = nil,
        generateReleaseNotes: Bool? = nil,
        makeLatest: GitHubContracts7.Repos.Releases.Request.Create.MakeLatest? = nil
    ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts7.Repos.Releases.Reply.CreateHeaders, GitHub.Release> {
        try await self.contract.repos.releases.create(
            owner: self.owner,
            repo: self.repo,
            GitHubContracts7.Repos.Releases.Request.Create(
                tagName: tagName,
                targetCommitish: targetCommitish,
                name: name,
                body: body,
                draft: draft,
                prerelease: prerelease,
                discussionCategoryName: discussionCategoryName,
                generateReleaseNotes: generateReleaseNotes,
                makeLatest: makeLatest
            )
        )
    }
}
