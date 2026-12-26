public import GitHub
import GitHub_API_Contracts_12
import GitHub_API_Contracts_2
public import GitHub_Types
public import GitHub_Types_2

extension GitHub.Path.Orgs.Item {
    public struct Installation: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
    }
}

extension GitHub.Path.Orgs.Item {
    public var installation: GitHub.Path.Orgs.Item.Installation { .init(contract: contract, org: org) }
}

extension GitHub.Path.Orgs.Item.Installation {
    public func get(clientId: Swift.String? = nil) async throws(GitHub.Failure) -> GitHub.Installation {
        try await self.contract.orgs.installation.get(org: self.org, GitHubContracts2.Orgs.Installation.Request.GetQuery(clientId: clientId))
    }
}
