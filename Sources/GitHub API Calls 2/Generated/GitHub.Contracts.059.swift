public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
import GitHub_API_Contracts_4
public import GitHub_Types
public import GitHub_Types_1

extension GitHub.Path.Repos.Item.Actions.Oidc.Customization {
    public struct Sub: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
    }
}

extension GitHub.Path.Repos.Item.Actions.Oidc.Customization {
    public var sub: GitHub.Path.Repos.Item.Actions.Oidc.Customization.Sub { .init(contract: contract, owner: owner, repo: repo) }
}

extension GitHub.Path.Repos.Item.Actions.Oidc.Customization.Sub {
    public func get() async throws(GitHub.Failure) -> GitHub.OidcCustomSubRepo { try await self.contract.repos.actions.oidc.customization.sub.get(owner: self.owner, repo: self.repo) }

    public func replace(useDefault: Bool, includeClaimKeys: [Swift.String]? = nil, useImmutableSubject: Bool? = nil) async throws(GitHub.Failure) {
        try await self.contract.repos.actions.oidc.customization.sub.replace(
            owner: self.owner,
            repo: self.repo,
            GitHubContracts4.Repos.Actions.Oidc.Customization.Sub.Request.Replace(useDefault: useDefault, includeClaimKeys: includeClaimKeys, useImmutableSubject: useImmutableSubject)
        )
    }
}
