public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_10
public import GitHub_Types

extension GitHub.Path.User {
    public struct Invitation: Sendable {
        package let contract: GitHubContracts.API
        package let invitationId: Int64
    }
}

extension GitHub.Path.User {
    public func invitation(_ invitationId: Int64) -> GitHub.Path.User.Invitation { .init(contract: contract, invitationId: invitationId) }
}

extension GitHub.Path.User.Invitation {
    public func update() async throws(GitHub.Failure) { try await self.contract.user.repositoryInvitations.update(invitationId: self.invitationId) }

    public func delete() async throws(GitHub.Failure) { try await self.contract.user.repositoryInvitations.delete(invitationId: self.invitationId) }
}
