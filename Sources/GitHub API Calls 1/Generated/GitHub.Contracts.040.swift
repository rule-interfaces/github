public import GitHub
import GitHub_API_Contracts_9
public import GitHub_Types
public import GitHub_Types_1

extension GitHub.Path.CodesOfConduct {
    public struct Item: Sendable {
        package let contract: GitHubContracts.API
        package let key: Swift.String
    }
}

extension GitHub.Path.CodesOfConduct {
    public func callAsFunction(_ key: Swift.String) -> GitHub.Path.CodesOfConduct.Item { .init(contract: contract, key: key) }
}

extension GitHub.Path.CodesOfConduct.Item {
    public func get() async throws(GitHub.Failure) -> GitHub.CodeOfConduct { try await self.contract.codesOfConduct.get(key: self.key) }
}
