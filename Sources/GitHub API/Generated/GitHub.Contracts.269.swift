public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_9
public import GitHub_Types
public import GitHub_Types_1

extension GitHub.Path.Enterprise.Actions.Oidc.Customization.Properties {
    public struct Repo: Sendable {
        package let contract: GitHubContracts.API
        package let enterprise: Swift.String
    }
}

extension GitHub.Path.Enterprise.Actions.Oidc.Customization.Properties {
    public var repo: GitHub.Path.Enterprise.Actions.Oidc.Customization.Properties.Repo { .init(contract: contract, enterprise: enterprise) }
}

extension GitHub.Path.Enterprise.Actions.Oidc.Customization.Properties.Repo {
    public func list() async throws(GitHub.Failure) -> [GitHub.OidcCustomPropertyInclusion] {
        try await self.contract.enterprises.actions.oidc.customization.properties.repo.list(enterprise: self.enterprise)
    }

    public func create(customPropertyName: Swift.String) async throws(GitHub.Failure) -> GitHub.OidcCustomPropertyInclusion {
        try await self.contract.enterprises.actions.oidc.customization.properties.repo.create(
            enterprise: self.enterprise,
            GitHubContracts9.Enterprises.Actions.Oidc.Customization.Properties.Repo.Request.Create(customPropertyName: customPropertyName)
        )
    }
}
