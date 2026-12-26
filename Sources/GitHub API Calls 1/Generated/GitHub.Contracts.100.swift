public import GitHub
import GitHub_API_Contracts_1
import GitHub_API_Contracts_12
public import GitHub_Types
public import GitHub_Types_1

extension GitHub.Path.Orgs.Item.Actions.HostedRunners.Images {
    public struct ImageDefinition: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
        package let imageDefinitionId: Int64
    }
}

extension GitHub.Path.Orgs.Item.Actions.HostedRunners.Images {
    public func imageDefinition(_ imageDefinitionId: Int64) -> GitHub.Path.Orgs.Item.Actions.HostedRunners.Images.ImageDefinition {
        .init(contract: contract, org: org, imageDefinitionId: imageDefinitionId)
    }
}

extension GitHub.Path.Orgs.Item.Actions.HostedRunners.Images.ImageDefinition {
    public func get() async throws(GitHub.Failure) -> GitHub.ActionsHostedRunnerCustomImage {
        try await self.contract.orgs.actions.hostedRunners.images.custom.get(org: self.org, imageDefinitionId: self.imageDefinitionId)
    }

    public func delete() async throws(GitHub.Failure) { try await self.contract.orgs.actions.hostedRunners.images.custom.delete(org: self.org, imageDefinitionId: self.imageDefinitionId) }
}
