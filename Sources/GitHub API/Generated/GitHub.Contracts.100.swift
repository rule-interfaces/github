public import Byte
public import GitHub
public import GitHub_API_Calls_1
public import GitHub_API_Calls_2
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_7
public import GitHub_Types
public import GitHub_Types_2
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path.Repos.Item.Release {
    public struct Assets: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
        package let releaseId: Int64
    }
}

extension GitHub.Path.Repos.Item.Release {
    public var assets: GitHub.Path.Repos.Item.Release.Assets { .init(contract: contract, owner: owner, repo: repo, releaseId: releaseId) }
}

extension GitHub.Path.Repos.Item.Release.Assets {
    public func list(perPage: Int64? = nil, page: Int64? = nil) async throws(GitHub.Failure) -> [GitHub.ReleaseAsset] {
        try await self.contract.repos.releases.assets.list(
            owner: self.owner,
            repo: self.repo,
            releaseId: self.releaseId,
            GitHubContracts7.Repos.Releases.Assets.Request.ListQuery(perPage: perPage, page: page)
        ).body
    }

    public func create(_ query: GitHubContracts7.Repos.Releases.Assets.Request.CreateQuery, _ request: [Byte]) async throws(GitHub.Failure) -> GitHub.ReleaseAsset {
        try await self.contract.repos.releases.assets.create(owner: self.owner, repo: self.repo, releaseId: self.releaseId, query, request)
    }

    public func listReply(
        perPage: Int64? = nil,
        page: Int64? = nil
    ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts7.Repos.Releases.Assets.Reply.ListHeaders, [GitHub.ReleaseAsset]> {
        try await self.contract.repos.releases.assets.list(
            owner: self.owner,
            repo: self.repo,
            releaseId: self.releaseId,
            GitHubContracts7.Repos.Releases.Assets.Request.ListQuery(perPage: perPage, page: page)
        )
    }
}
