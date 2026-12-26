public import GitHub
import GitHub_API_Contracts_1
import GitHub_API_Contracts_12
public import GitHub_Types

extension GitHub.Path.Orgs.Item.Actions.Oidc.Customization.Properties {
    public struct CustomProperty: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
        package let customPropertyName: Swift.String
    }
}

extension GitHub.Path.Orgs.Item.Actions.Oidc.Customization.Properties {
    public func customProperty(_ customPropertyName: Swift.String) -> GitHub.Path.Orgs.Item.Actions.Oidc.Customization.Properties.CustomProperty {
        .init(contract: contract, org: org, customPropertyName: customPropertyName)
    }
}

extension GitHub.Path.Orgs.Item.Actions.Oidc.Customization.Properties.CustomProperty {
    public func delete() async throws(GitHub.Failure) { try await self.contract.orgs.actions.oidc.customization.properties.repo.delete(org: self.org, customPropertyName: self.customPropertyName) }
}
