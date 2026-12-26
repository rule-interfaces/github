public import GitHub
import GitHub_API_Contracts_9
public import GitHub_Types
public import GitHub_Types_2

extension GitHub.Path {
    public struct Feeds: Sendable {
        package let contract: GitHubContracts.API
    }
}

extension GitHub.Path {
    public var feeds: GitHub.Path.Feeds { .init(contract: contract) }
}

extension GitHub.Path.Feeds {
    public func get() async throws(GitHub.Failure) -> GitHub.Feed { try await self.contract.feeds.get() }
}
