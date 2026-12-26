public import GitHub
public import GitHub_API_Calls_1
public import GitHub_API_Calls_2
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_6
public import GitHub_Types

extension GitHub.Path.Repos.Item {
    public struct Invitation: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
        package let invitationId: Int64
    }
}

extension GitHub.Path.Repos.Item {
    public func invitation(_ invitationId: Int64) -> GitHub.Path.Repos.Item.Invitation { .init(contract: contract, owner: owner, repo: repo, invitationId: invitationId) }
}

extension GitHub.Path.Repos.Item.Invitation {
    public func update(permissions: GitHubContracts6.Repos.Invitations.Request.Update.Permissions? = nil) async throws(GitHub.Failure) -> GitHub.RepositoryInvitation {
        try await self.contract.repos.invitations.update(
            owner: self.owner,
            repo: self.repo,
            invitationId: self.invitationId,
            GitHubContracts6.Repos.Invitations.Request.Update(permissions: permissions)
        )
    }

    public func delete() async throws(GitHub.Failure) { try await self.contract.repos.invitations.delete(owner: self.owner, repo: self.repo, invitationId: self.invitationId) }
}
