public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
import GitHub_API_Contracts_5
public import GitHub_Types
public import GitHub_Types_2

extension GitHub.Path.Repos.Item.Collaborators.Item {
    public struct Permission: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
        package let username: Swift.String
    }
}

extension GitHub.Path.Repos.Item.Collaborators.Item {
    public var permission: GitHub.Path.Repos.Item.Collaborators.Item.Permission { .init(contract: contract, owner: owner, repo: repo, username: username) }
}

extension GitHub.Path.Repos.Item.Collaborators.Item.Permission {
    public func get() async throws(GitHub.Failure) -> GitHub.RepositoryCollaboratorPermission {
        try await self.contract.repos.collaborators.permission.get(owner: self.owner, repo: self.repo, username: self.username)
    }
}
