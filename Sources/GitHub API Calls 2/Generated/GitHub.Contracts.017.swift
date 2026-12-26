public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_3
public import GitHub_Types
public import GitHub_Types_1

extension GitHub.Path.Orgs.Item.Package {
    public struct Versions: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
        package let packageType: Swift.String
        package let packageName: Swift.String
    }
}

extension GitHub.Path.Orgs.Item.Package {
    public var versions: GitHub.Path.Orgs.Item.Package.Versions { .init(contract: contract, org: org, packageType: packageType, packageName: packageName) }
}

extension GitHub.Path.Orgs.Item.Package.Versions {
    public func list(page: Int64? = nil, perPage: Int64? = nil, state: GitHubContracts3.Orgs.Packages.Versions.Request.ListQuery.State? = nil) async throws(GitHub.Failure) -> [GitHub.PackageVersion] {
        try await self.contract.orgs.packages.versions.list(
            org: self.org,
            packageType: self.packageType,
            packageName: self.packageName,
            GitHubContracts3.Orgs.Packages.Versions.Request.ListQuery(page: page, perPage: perPage, state: state)
        )
    }
}
