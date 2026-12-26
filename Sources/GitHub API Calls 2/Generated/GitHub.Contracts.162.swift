public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
import GitHub_API_Contracts_5
public import GitHub_Types
public import GitHub_Types_1

extension GitHub.Path.Repos.Item.Codespaces {
    public struct PermissionsCheck: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
    }
}

extension GitHub.Path.Repos.Item.Codespaces {
    public var permissionsCheck: GitHub.Path.Repos.Item.Codespaces.PermissionsCheck { .init(contract: contract, owner: owner, repo: repo) }
}

extension GitHub.Path.Repos.Item.Codespaces.PermissionsCheck {
    public func get(ref: Swift.String, devcontainerPath: Swift.String) async throws(GitHub.Failure) -> GitHub.CodespacesPermissionsCheckForDevcontainer {
        try await self.contract.repos.codespaces.permissionsCheck.get(
            owner: self.owner,
            repo: self.repo,
            GitHubContracts5.Repos.Codespaces.PermissionsCheck.Request.GetQuery(ref: ref, devcontainerPath: devcontainerPath)
        )
    }
}
