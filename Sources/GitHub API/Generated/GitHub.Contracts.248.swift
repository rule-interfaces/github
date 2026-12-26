public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_11
public import GitHub_Types

extension GitHub.Path {
    public struct Zen: Sendable {
        package let contract: GitHubContracts.API
    }
}

extension GitHub.Path {
    public var zen: GitHub.Path.Zen { .init(contract: contract) }
}

extension GitHub.Path.Zen {
    public func get() async throws(GitHub.Failure) -> Swift.String { try await self.contract.zen.get() }
}
