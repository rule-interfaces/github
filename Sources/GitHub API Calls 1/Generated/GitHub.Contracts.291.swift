public import GitHub
import GitHub_API_Contracts_12
import GitHub_API_Contracts_3
public import GitHub_Types
public import GitHub_Types_1

extension GitHub.Path.Orgs.Item.Properties.Installations {
    public struct Values: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
    }
}

extension GitHub.Path.Orgs.Item.Properties.Installations {
    public var values: GitHub.Path.Orgs.Item.Properties.Installations.Values { .init(contract: contract, org: org) }
}

extension GitHub.Path.Orgs.Item.Properties.Installations.Values {
    public func update(repositoryNames: [Swift.String], properties: [GitHub.CustomPropertyValue]) async throws(GitHub.Failure) {
        try await self.contract.orgs.properties.installations.values.update(
            org: self.org,
            GitHubContracts3.Orgs.Properties.Installations.Values.Request.UpdateOrgRequest(repositoryNames: repositoryNames, properties: properties)
        )
    }
}
