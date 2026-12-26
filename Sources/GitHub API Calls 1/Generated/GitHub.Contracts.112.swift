public import GitHub
import GitHub_API_Contracts_1
import GitHub_API_Contracts_12
public import GitHub_Types
public import GitHub_Types_1

extension GitHub.Path.Orgs.Item.Actions.Permissions {
    public struct ArtifactAndLogRetention: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
    }
}

extension GitHub.Path.Orgs.Item.Actions.Permissions {
    public var artifactAndLogRetention: GitHub.Path.Orgs.Item.Actions.Permissions.ArtifactAndLogRetention { .init(contract: contract, org: org) }
}

extension GitHub.Path.Orgs.Item.Actions.Permissions.ArtifactAndLogRetention {
    public func get() async throws(GitHub.Failure) -> GitHub.ActionsArtifactAndLogRetentionResponse { try await self.contract.orgs.actions.permissions.artifactAndLogRetention.get(org: self.org) }

    public func replace(days: Int64) async throws(GitHub.Failure) {
        try await self.contract.orgs.actions.permissions.artifactAndLogRetention.replace(org: self.org, GitHubContracts1.Orgs.Actions.Permissions.ArtifactAndLogRetention.Request.Replace(days: days))
    }
}
