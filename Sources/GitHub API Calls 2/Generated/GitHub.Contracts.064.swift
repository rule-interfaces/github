public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
import GitHub_API_Contracts_4
public import GitHub_Types
public import GitHub_Types_1

extension GitHub.Path.Repos.Item.Actions.Permissions {
    public struct ArtifactAndLogRetention: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
    }
}

extension GitHub.Path.Repos.Item.Actions.Permissions {
    public var artifactAndLogRetention: GitHub.Path.Repos.Item.Actions.Permissions.ArtifactAndLogRetention { .init(contract: contract, owner: owner, repo: repo) }
}

extension GitHub.Path.Repos.Item.Actions.Permissions.ArtifactAndLogRetention {
    public func get() async throws(GitHub.Failure) -> GitHub.ActionsArtifactAndLogRetentionResponse {
        try await self.contract.repos.actions.permissions.artifactAndLogRetention.get(owner: self.owner, repo: self.repo)
    }

    public func replace(days: Int64) async throws(GitHub.Failure) {
        try await self.contract.repos.actions.permissions.artifactAndLogRetention.replace(
            owner: self.owner,
            repo: self.repo,
            GitHubContracts4.Repos.Actions.Permissions.ArtifactAndLogRetention.Request.Replace(days: days)
        )
    }
}
