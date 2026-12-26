public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
import GitHub_API_Contracts_3
public import GitHub_Types
public import GitHub_Types_1

extension GitHub.Path.Orgs.Item.Package {
    public struct PackageVersion: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
        package let packageType: Swift.String
        package let packageName: Swift.String
        package let packageVersionId: Int64
    }
}

extension GitHub.Path.Orgs.Item.Package {
    public func packageVersion(_ packageVersionId: Int64) -> GitHub.Path.Orgs.Item.Package.PackageVersion {
        .init(contract: contract, org: org, packageType: packageType, packageName: packageName, packageVersionId: packageVersionId)
    }
}

extension GitHub.Path.Orgs.Item.Package.PackageVersion {
    public func get() async throws(GitHub.Failure) -> GitHub.PackageVersion {
        try await self.contract.orgs.packages.versions.get(org: self.org, packageType: self.packageType, packageName: self.packageName, packageVersionId: self.packageVersionId)
    }

    public func delete() async throws(GitHub.Failure) {
        try await self.contract.orgs.packages.versions.delete(org: self.org, packageType: self.packageType, packageName: self.packageName, packageVersionId: self.packageVersionId)
    }

    public func restore() async throws(GitHub.Failure) {
        try await self.contract.orgs.packages.versions.restore(org: self.org, packageType: self.packageType, packageName: self.packageName, packageVersionId: self.packageVersionId)
    }
}
