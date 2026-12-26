public import GitHub
public import GitHub_API_Calls_1
public import GitHub_API_Contracts_10
public import GitHub_Types

extension GitHub.Path.Users.Item {
    public struct Packages: Sendable {
        package let contract: GitHubContracts.API
        package let username: Swift.String
    }
}

extension GitHub.Path.Users.Item {
    public var packages: GitHub.Path.Users.Item.Packages { .init(contract: contract, username: username) }
}

extension GitHub.Path.Users.Item.Packages {
    public func list(
        packageType: GitHubContracts10.Users.Packages.Request.ListQuery.PackageType,
        visibility: GitHubContracts10.Users.Packages.Request.ListQuery.Visibility? = nil,
        page: Int64? = nil,
        perPage: Int64? = nil
    ) async throws(GitHub.Failure) -> [GitHub.Package] {
        try await self.contract.users.packages.list(
            username: self.username,
            GitHubContracts10.Users.Packages.Request.ListQuery(packageType: packageType, visibility: visibility, page: page, perPage: perPage)
        )
    }
}
