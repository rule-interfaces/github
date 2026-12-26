public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_10
public import GitHub_Types
public import GitHub_Types_1

extension GitHub.Path.Users.Item.Package {
    public struct Versions: Sendable {
        package let contract: GitHubContracts.API
        package let username: Swift.String
        package let packageType: Swift.String
        package let packageName: Swift.String
    }
}

extension GitHub.Path.Users.Item.Package {
    public var versions: GitHub.Path.Users.Item.Package.Versions { .init(contract: contract, username: username, packageType: packageType, packageName: packageName) }
}

extension GitHub.Path.Users.Item.Package.Versions {
    public func list() async throws(GitHub.Failure) -> [GitHub.PackageVersion] {
        try await self.contract.users.packages.versions.list(username: self.username, packageType: self.packageType, packageName: self.packageName)
    }
}
