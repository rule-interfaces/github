public import GitHub
import GitHub_API_Contracts_12
import GitHub_API_Contracts_3
public import GitHub_Types
public import GitHub_Types_1

extension GitHub.Path.Orgs.Item.Properties.Installations {
    public struct Schema: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
    }
}

extension GitHub.Path.Orgs.Item.Properties.Installations {
    public var schema: GitHub.Path.Orgs.Item.Properties.Installations.Schema { .init(contract: contract, org: org) }
}

extension GitHub.Path.Orgs.Item.Properties.Installations.Schema {
    public func list() async throws(GitHub.Failure) -> [GitHub.ExternalProperty] { try await self.contract.orgs.properties.installations.schema.list(org: self.org) }
}
