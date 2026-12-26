public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_9
public import GitHub_Types
public import GitHub_Types_1

extension GitHub.Path {
    public struct License: Sendable {
        package let contract: GitHubContracts.API
        package let license: Swift.String
    }
}

extension GitHub.Path {
    public func license(_ license: Swift.String) -> GitHub.Path.License { .init(contract: contract, license: license) }
}

extension GitHub.Path.License {
    public func get() async throws(GitHub.Failure) -> GitHub.License { try await self.contract.licenses.get(license: self.license) }
}
