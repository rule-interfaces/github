public import GitHub
import GitHub_API_Contracts_1
import GitHub_API_Contracts_12
public import GitHub_Types
public import GitHub_Types_1

extension GitHub.Path.Orgs.Item.Actions.Oidc.Customization.Properties {
    public struct Repo: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
    }
}

extension GitHub.Path.Orgs.Item.Actions.Oidc.Customization.Properties {
    public var repo: GitHub.Path.Orgs.Item.Actions.Oidc.Customization.Properties.Repo { .init(contract: contract, org: org) }
}

extension GitHub.Path.Orgs.Item.Actions.Oidc.Customization.Properties.Repo {
    public func list() async throws(GitHub.Failure) -> [GitHub.OidcCustomPropertyInclusion] { try await self.contract.orgs.actions.oidc.customization.properties.repo.list(org: self.org) }

    public func create(customPropertyName: Swift.String) async throws(GitHub.Failure) -> GitHub.OidcCustomPropertyInclusion {
        try await self.contract.orgs.actions.oidc.customization.properties.repo.create(
            org: self.org,
            GitHubContracts1.Orgs.Actions.Oidc.Customization.Properties.Repo.Request.Create(customPropertyName: customPropertyName)
        )
    }
}
