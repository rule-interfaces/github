public import GitHub
import GitHub_API_Contracts_12
import GitHub_API_Contracts_3
public import GitHub_Types
public import GitHub_Types_1

extension GitHub.Path.Orgs.Item.Properties {
    public struct Installations: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
    }
}

extension GitHub.Path.Orgs.Item.Properties {
    public var installations: GitHub.Path.Orgs.Item.Properties.Installations { .init(contract: contract, org: org) }
}

extension GitHub.Path.Orgs.Item.Properties.Installations {
    public func list() async throws(GitHub.Failure) -> [GitHub.OrganizationExternalPropertyInstallation] { try await self.contract.orgs.properties.installations.list(org: self.org) }

    public func create(displayName: Swift.String, installationId: Int64? = nil) async throws(GitHub.Failure) -> GitHub.OrganizationExternalPropertyInstallation {
        try await self.contract.orgs.properties.installations.create(
            org: self.org,
            GitHubContracts3.Orgs.Properties.Installations.Request.Create(displayName: displayName, installationId: installationId)
        )
    }
}
