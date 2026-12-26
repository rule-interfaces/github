public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
import GitHub_API_Contracts_7
public import GitHub_Types
public import GitHub_Types_2

extension GitHub.Path.Repos.Item.Releases {
    public struct Asset: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
        package let assetId: Int64
    }
}

extension GitHub.Path.Repos.Item.Releases {
    public func asset(_ assetId: Int64) -> GitHub.Path.Repos.Item.Releases.Asset { .init(contract: contract, owner: owner, repo: repo, assetId: assetId) }
}

extension GitHub.Path.Repos.Item.Releases.Asset {
    public func get() async throws(GitHub.Failure) -> GitHub.ReleaseAsset { try await self.contract.repos.releases.assets.get(owner: self.owner, repo: self.repo, assetId: self.assetId) }

    public func update(name: Swift.String? = nil, label: Swift.String? = nil, state: Swift.String? = nil) async throws(GitHub.Failure) -> GitHub.ReleaseAsset {
        try await self.contract.repos.releases.assets.update(
            owner: self.owner,
            repo: self.repo,
            assetId: self.assetId,
            GitHubContracts7.Repos.Releases.Assets.Request.Update(name: name, label: label, state: state)
        )
    }

    public func delete() async throws(GitHub.Failure) { try await self.contract.repos.releases.assets.delete(owner: self.owner, repo: self.repo, assetId: self.assetId) }
}
