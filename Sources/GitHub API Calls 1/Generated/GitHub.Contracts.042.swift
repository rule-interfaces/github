public import GitHub
import GitHub_API_Contracts_9
public import GitHub_Types

extension GitHub.Path {
    public struct Emojis: Sendable {
        package let contract: GitHubContracts.API
    }
}

extension GitHub.Path {
    public var emojis: GitHub.Path.Emojis { .init(contract: contract) }
}

extension GitHub.Path.Emojis {
    public func get() async throws(GitHub.Failure) -> [Swift.String: Swift.String] { try await self.contract.emojis.get() }
}

extension GitHub.Path {
    public struct Enterprises: Sendable {
        package let contract: GitHubContracts.API
    }
}

extension GitHub.Path {
    public var enterprises: GitHub.Path.Enterprises { .init(contract: contract) }
}
