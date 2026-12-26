public import GitHub
import GitHub_API_Contracts_12
import GitHub_API_Contracts_3
public import GitHub_Types
public import GitHub_Types_1

extension GitHub.Path.Orgs.Item.Properties {
    public struct Schema: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
    }
}

extension GitHub.Path.Orgs.Item.Properties {
    public var schema: GitHub.Path.Orgs.Item.Properties.Schema { .init(contract: contract, org: org) }
}

extension GitHub.Path.Orgs.Item.Properties.Schema {
    public func list() async throws(GitHub.Failure) -> [GitHub.CustomProperty] { try await self.contract.orgs.properties.schema.list(org: self.org) }

    public func update(properties: [GitHub.CustomPropertyBatchItemPayload]) async throws(GitHub.Failure) -> [GitHub.CustomProperty] {
        try await self.contract.orgs.properties.schema.update(org: self.org, GitHubContracts3.Orgs.Properties.Schema.Request.Update(properties: properties))
    }
}
