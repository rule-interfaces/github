public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_10
public import GitHub_Types
public import GitHub_Types_1

extension GitHub.Path.User.Package {
    public struct PackageVersion: Sendable {
        package let contract: GitHubContracts.API
        package let packageType: Swift.String
        package let packageName: Swift.String
        package let packageVersionId: Int64
    }
}

extension GitHub.Path.User.Package {
    public func packageVersion(_ packageVersionId: Int64) -> GitHub.Path.User.Package.PackageVersion {
        .init(contract: contract, packageType: packageType, packageName: packageName, packageVersionId: packageVersionId)
    }
}

extension GitHub.Path.User.Package.PackageVersion {
    public func get() async throws(GitHub.Failure) -> GitHub.PackageVersion {
        try await self.contract.user.packages.versions.get(packageType: self.packageType, packageName: self.packageName, packageVersionId: self.packageVersionId)
    }

    public func delete() async throws(GitHub.Failure) {
        try await self.contract.user.packages.versions.delete(packageType: self.packageType, packageName: self.packageName, packageVersionId: self.packageVersionId)
    }

    public func restore() async throws(GitHub.Failure) {
        try await self.contract.user.packages.versions.restore(packageType: self.packageType, packageName: self.packageName, packageVersionId: self.packageVersionId)
    }
}
