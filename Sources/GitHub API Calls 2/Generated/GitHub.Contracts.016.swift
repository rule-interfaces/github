public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
import GitHub_API_Contracts_3
public import GitHub_Types

extension GitHub.Path.Orgs.Item {
    public struct Package: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
        package let packageType: Swift.String
        package let packageName: Swift.String
    }
}

extension GitHub.Path.Orgs.Item {
    public func package(_ packageType: Swift.String, _ packageName: Swift.String) -> GitHub.Path.Orgs.Item.Package {
        .init(contract: contract, org: org, packageType: packageType, packageName: packageName)
    }
}

extension GitHub.Path.Orgs.Item.Package {
    public func get() async throws(GitHub.Failure) -> GitHub.Package { try await self.contract.orgs.packages.get(org: self.org, packageType: self.packageType, packageName: self.packageName) }

    public func delete() async throws(GitHub.Failure) { try await self.contract.orgs.packages.delete(org: self.org, packageType: self.packageType, packageName: self.packageName) }

    public func restore(token: Swift.String? = nil) async throws(GitHub.Failure) {
        try await self.contract.orgs.packages.restore(org: self.org, packageType: self.packageType, packageName: self.packageName, GitHubContracts3.Orgs.Packages.Request.RestoreQuery(token: token))
    }
}
