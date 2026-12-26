public import GitHub
import GitHub_API_Contracts_1
import GitHub_API_Contracts_12
public import GitHub_Types
public import GitHub_Types_1

extension GitHub.Path.Orgs.Item.Actions.HostedRunners.Images.ImageDefinition {
    public struct Version: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
        package let imageDefinitionId: Int64
        package let version: Swift.String
    }
}

extension GitHub.Path.Orgs.Item.Actions.HostedRunners.Images.ImageDefinition {
    public func version(_ version: Swift.String) -> GitHub.Path.Orgs.Item.Actions.HostedRunners.Images.ImageDefinition.Version {
        .init(contract: contract, org: org, imageDefinitionId: imageDefinitionId, version: version)
    }
}

extension GitHub.Path.Orgs.Item.Actions.HostedRunners.Images.ImageDefinition.Version {
    public func get() async throws(GitHub.Failure) -> GitHub.ActionsHostedRunnerCustomImageVersion {
        try await self.contract.orgs.actions.hostedRunners.images.custom.versions.get(org: self.org, imageDefinitionId: self.imageDefinitionId, version: self.version)
    }

    public func delete() async throws(GitHub.Failure) {
        try await self.contract.orgs.actions.hostedRunners.images.custom.versions.delete(org: self.org, imageDefinitionId: self.imageDefinitionId, version: self.version)
    }
}
