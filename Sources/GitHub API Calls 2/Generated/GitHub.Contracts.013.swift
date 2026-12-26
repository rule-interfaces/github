public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
import GitHub_API_Contracts_3
public import GitHub_Types
public import GitHub_Types_2

extension GitHub.Path.Orgs.Item {
    public struct Role: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
        package let roleId: Int64
    }
}

extension GitHub.Path.Orgs.Item {
    public func role(_ roleId: Int64) -> GitHub.Path.Orgs.Item.Role { .init(contract: contract, org: org, roleId: roleId) }
}

extension GitHub.Path.Orgs.Item.Role {
    public func get() async throws(GitHub.Failure) -> GitHub.OrganizationRole { try await self.contract.orgs.organizationRoles.get(org: self.org, roleId: self.roleId) }
}
