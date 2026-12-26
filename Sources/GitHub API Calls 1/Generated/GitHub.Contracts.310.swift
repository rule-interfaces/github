public import GitHub
import GitHub_API_Contracts_12
import GitHub_API_Contracts_3
public import GitHub_Types
public import GitHub_Types_2

extension GitHub.Path.Orgs.Item {
    public struct SecurityManagers: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
    }
}

extension GitHub.Path.Orgs.Item {
    public var securityManagers: GitHub.Path.Orgs.Item.SecurityManagers { .init(contract: contract, org: org) }
}

extension GitHub.Path.Orgs.Item.SecurityManagers {
    public func list() async throws(GitHub.Failure) -> [GitHub.TeamSimple] { try await self.contract.orgs.securityManagers.list(org: self.org) }
}
