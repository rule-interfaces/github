public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_10
public import GitHub_Types
public import GitHub_Types_1

extension GitHub.Path.Users.Item.Package {
    public struct PackageVersion: Sendable {
        package let contract: GitHubContracts.API
        package let username: Swift.String
        package let packageType: Swift.String
        package let packageName: Swift.String
        package let packageVersionId: Int64
    }
}

extension GitHub.Path.Users.Item.Package {
    public func packageVersion(_ packageVersionId: Int64) -> GitHub.Path.Users.Item.Package.PackageVersion {
        .init(contract: contract, username: username, packageType: packageType, packageName: packageName, packageVersionId: packageVersionId)
    }
}

extension GitHub.Path.Users.Item.Package.PackageVersion {
    public func get() async throws(GitHub.Failure) -> GitHub.PackageVersion {
        try await self.contract.users.packages.versions.get(username: self.username, packageType: self.packageType, packageName: self.packageName, packageVersionId: self.packageVersionId)
    }

    public func delete() async throws(GitHub.Failure) {
        try await self.contract.users.packages.versions.delete(username: self.username, packageType: self.packageType, packageName: self.packageName, packageVersionId: self.packageVersionId)
    }

    public func restore() async throws(GitHub.Failure) {
        try await self.contract.users.packages.versions.restore(username: self.username, packageType: self.packageType, packageName: self.packageName, packageVersionId: self.packageVersionId)
    }
}
