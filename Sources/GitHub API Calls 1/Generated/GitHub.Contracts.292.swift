public import GitHub
import GitHub_API_Contracts_12
import GitHub_API_Contracts_3
public import GitHub_Types
public import GitHub_Types_1

extension GitHub.Path.Orgs.Item.Properties.Installations {
    public struct Property: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
        package let propertyName: Swift.String
    }
}

extension GitHub.Path.Orgs.Item.Properties.Installations {
    public func property(_ propertyName: Swift.String) -> GitHub.Path.Orgs.Item.Properties.Installations.Property { .init(contract: contract, org: org, propertyName: propertyName) }
}

extension GitHub.Path.Orgs.Item.Properties.Installations.Property {
    public func update(repositoryValues: [GitHub.RepositoryExternalPropertyPayload]) async throws(GitHub.Failure) {
        try await self.contract.orgs.properties.installations.values.update(
            org: self.org,
            propertyName: self.propertyName,
            GitHubContracts3.Orgs.Properties.Installations.Values.Request.UpdateOrgPropertyName(repositoryValues: repositoryValues)
        )
    }

    public func delete() async throws(GitHub.Failure) { try await self.contract.orgs.properties.installations.values.delete(org: self.org, propertyName: self.propertyName) }
}
