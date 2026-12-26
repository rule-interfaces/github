public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_10
public import GitHub_Types

extension GitHub.Path.Users.Item {
    public struct Package: Sendable {
        package let contract: GitHubContracts.API
        package let username: Swift.String
        package let packageType: Swift.String
        package let packageName: Swift.String
    }
}

extension GitHub.Path.Users.Item {
    public func package(_ packageType: Swift.String, _ packageName: Swift.String) -> GitHub.Path.Users.Item.Package {
        .init(contract: contract, username: username, packageType: packageType, packageName: packageName)
    }
}

extension GitHub.Path.Users.Item.Package {
    public func get() async throws(GitHub.Failure) -> GitHub.Package {
        try await self.contract.users.packages.get(username: self.username, packageType: self.packageType, packageName: self.packageName)
    }

    public func delete() async throws(GitHub.Failure) { try await self.contract.users.packages.delete(username: self.username, packageType: self.packageType, packageName: self.packageName) }

    public func restore(token: Swift.String? = nil) async throws(GitHub.Failure) {
        try await self.contract.users.packages.restore(
            username: self.username,
            packageType: self.packageType,
            packageName: self.packageName,
            GitHubContracts10.Users.Packages.Request.RestoreQuery(token: token)
        )
    }
}
