public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
import GitHub_API_Contracts_2
public import GitHub_Types

extension GitHub.Path.Orgs.Item {
    public struct Invitation: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
        package let invitationId: Int64
    }
}

extension GitHub.Path.Orgs.Item {
    public func invitation(_ invitationId: Int64) -> GitHub.Path.Orgs.Item.Invitation { .init(contract: contract, org: org, invitationId: invitationId) }
}

extension GitHub.Path.Orgs.Item.Invitation {
    public func delete() async throws(GitHub.Failure) { try await self.contract.orgs.invitations.delete(org: self.org, invitationId: self.invitationId) }
}
