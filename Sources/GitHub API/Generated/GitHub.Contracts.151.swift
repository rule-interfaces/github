public import GitHub
public import GitHub_API_Calls_1
public import GitHub_API_Contracts_10
public import GitHub_Types

extension GitHub.Path.User {
    public struct Packages: Sendable {
        package let contract: GitHubContracts.API
    }
}

extension GitHub.Path.User {
    public var packages: GitHub.Path.User.Packages { .init(contract: contract) }
}

extension GitHub.Path.User.Packages {
    public func list(
        packageType: GitHubContracts10.User.Packages.Request.ListQuery.PackageType,
        visibility: GitHubContracts10.User.Packages.Request.ListQuery.Visibility? = nil,
        page: Int64? = nil,
        perPage: Int64? = nil
    ) async throws(GitHub.Failure) -> [GitHub.Package] {
        try await self.contract.user.packages.list(GitHubContracts10.User.Packages.Request.ListQuery(packageType: packageType, visibility: visibility, page: page, perPage: perPage))
    }
}
