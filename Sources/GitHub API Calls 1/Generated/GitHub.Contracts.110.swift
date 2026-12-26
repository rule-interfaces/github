public import GitHub
import GitHub_API_Contracts_1
import GitHub_API_Contracts_12
public import GitHub_Types
public import GitHub_Types_1

extension GitHub.Path.Orgs.Item.Actions.Oidc.Customization {
    public struct Sub: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
    }
}

extension GitHub.Path.Orgs.Item.Actions.Oidc.Customization {
    public var sub: GitHub.Path.Orgs.Item.Actions.Oidc.Customization.Sub { .init(contract: contract, org: org) }
}

extension GitHub.Path.Orgs.Item.Actions.Oidc.Customization.Sub {
    public func get() async throws(GitHub.Failure) -> GitHub.OidcCustomSub { try await self.contract.orgs.actions.oidc.customization.sub.get(org: self.org) }

    public func replace(includeClaimKeys: [Swift.String]? = nil, useImmutableSubject: Bool? = nil) async throws(GitHub.Failure) {
        try await self.contract.orgs.actions.oidc.customization.sub.replace(
            org: self.org,
            GitHubContracts1.Orgs.Actions.Oidc.Customization.Sub.Request.Replace(includeClaimKeys: includeClaimKeys, useImmutableSubject: useImmutableSubject)
        )
    }
}
