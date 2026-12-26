public import GitHub
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_3
public import GitHub_Types

extension GitHub.Path.Orgs.Item {
    public struct OrganizationRoles: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
    }
}

extension GitHub.Path.Orgs.Item {
    public var organizationRoles: GitHub.Path.Orgs.Item.OrganizationRoles { .init(contract: contract, org: org) }
}

extension GitHub.Path.Orgs.Item.OrganizationRoles {
    public func list() async throws(GitHub.Failure) -> GitHubContracts3.Orgs.OrganizationRoles.Reply.List { try await self.contract.orgs.organizationRoles.list(org: self.org) }
}
