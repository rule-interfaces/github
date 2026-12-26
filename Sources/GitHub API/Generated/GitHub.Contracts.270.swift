public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_9
public import GitHub_Types

extension GitHub.Path.Enterprise.Actions.Oidc.Customization.Properties {
    public struct CustomProperty: Sendable {
        package let contract: GitHubContracts.API
        package let enterprise: Swift.String
        package let customPropertyName: Swift.String
    }
}

extension GitHub.Path.Enterprise.Actions.Oidc.Customization.Properties {
    public func customProperty(_ customPropertyName: Swift.String) -> GitHub.Path.Enterprise.Actions.Oidc.Customization.Properties.CustomProperty {
        .init(contract: contract, enterprise: enterprise, customPropertyName: customPropertyName)
    }
}

extension GitHub.Path.Enterprise.Actions.Oidc.Customization.Properties.CustomProperty {
    public func delete() async throws(GitHub.Failure) {
        try await self.contract.enterprises.actions.oidc.customization.properties.repo.delete(enterprise: self.enterprise, customPropertyName: self.customPropertyName)
    }
}
