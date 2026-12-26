public import GitHub
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_3
public import GitHub_Types

extension GitHub.Path.Orgs.Item {
    public struct Packages: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
    }
}

extension GitHub.Path.Orgs.Item {
    public var packages: GitHub.Path.Orgs.Item.Packages { .init(contract: contract, org: org) }
}

extension GitHub.Path.Orgs.Item.Packages {
    public func list(
        packageType: GitHubContracts3.Orgs.Packages.Request.ListQuery.PackageType,
        visibility: GitHubContracts3.Orgs.Packages.Request.ListQuery.Visibility? = nil,
        page: Int64? = nil,
        perPage: Int64? = nil
    ) async throws(GitHub.Failure) -> [GitHub.Package] {
        try await self.contract.orgs.packages.list(org: self.org, GitHubContracts3.Orgs.Packages.Request.ListQuery(packageType: packageType, visibility: visibility, page: page, perPage: perPage))
    }
}
