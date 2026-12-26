public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_10
public import GitHub_Types

extension GitHub.Path.User {
    public struct Package: Sendable {
        package let contract: GitHubContracts.API
        package let packageType: Swift.String
        package let packageName: Swift.String
    }
}

extension GitHub.Path.User {
    public func package(_ packageType: Swift.String, _ packageName: Swift.String) -> GitHub.Path.User.Package { .init(contract: contract, packageType: packageType, packageName: packageName) }
}

extension GitHub.Path.User.Package {
    public func get() async throws(GitHub.Failure) -> GitHub.Package { try await self.contract.user.packages.get(packageType: self.packageType, packageName: self.packageName) }

    public func delete() async throws(GitHub.Failure) { try await self.contract.user.packages.delete(packageType: self.packageType, packageName: self.packageName) }

    public func restore(token: Swift.String? = nil) async throws(GitHub.Failure) {
        try await self.contract.user.packages.restore(packageType: self.packageType, packageName: self.packageName, GitHubContracts10.User.Packages.Request.RestoreQuery(token: token))
    }
}
