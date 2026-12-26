public import GitHub
public import GitHub_API_Calls_1
public import GitHub_API_Contracts_10
public import GitHub_Types
public import GitHub_Types_1

extension GitHub.Path.User.Package {
    public struct Versions: Sendable {
        package let contract: GitHubContracts.API
        package let packageType: Swift.String
        package let packageName: Swift.String
    }
}

extension GitHub.Path.User.Package {
    public var versions: GitHub.Path.User.Package.Versions { .init(contract: contract, packageType: packageType, packageName: packageName) }
}

extension GitHub.Path.User.Package.Versions {
    public func list(
        page: Int64? = nil,
        perPage: Int64? = nil,
        state: GitHubContracts10.User.Packages.Versions.Request.ListQuery.State? = nil
    ) async throws(GitHub.Failure) -> [GitHub.PackageVersion] {
        try await self.contract.user.packages.versions.list(
            packageType: self.packageType,
            packageName: self.packageName,
            GitHubContracts10.User.Packages.Versions.Request.ListQuery(page: page, perPage: perPage, state: state)
        )
    }
}
