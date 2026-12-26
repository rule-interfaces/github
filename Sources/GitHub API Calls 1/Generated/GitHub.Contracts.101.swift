public import GitHub
public import GitHub_API_Contracts_1
import GitHub_API_Contracts_12
public import GitHub_Types

extension GitHub.Path.Orgs.Item.Actions.HostedRunners.Images.ImageDefinition {
    public struct Versions: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
        package let imageDefinitionId: Int64
    }
}

extension GitHub.Path.Orgs.Item.Actions.HostedRunners.Images.ImageDefinition {
    public var versions: GitHub.Path.Orgs.Item.Actions.HostedRunners.Images.ImageDefinition.Versions { .init(contract: contract, org: org, imageDefinitionId: imageDefinitionId) }
}

extension GitHub.Path.Orgs.Item.Actions.HostedRunners.Images.ImageDefinition.Versions {
    public func list() async throws(GitHub.Failure) -> GitHubContracts1.Orgs.Actions.HostedRunners.Images.Custom.Versions.Reply.List {
        try await self.contract.orgs.actions.hostedRunners.images.custom.versions.list(org: self.org, imageDefinitionId: self.imageDefinitionId)
    }
}
