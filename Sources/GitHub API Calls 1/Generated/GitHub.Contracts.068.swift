public import GitHub
import GitHub_API_Contracts_9
public import GitHub_Types
public import GitHub_Types_1

extension GitHub.Path {
    public struct Meta: Sendable {
        package let contract: GitHubContracts.API
    }
}

extension GitHub.Path {
    public var meta: GitHub.Path.Meta { .init(contract: contract) }
}

extension GitHub.Path.Meta {
    public func get() async throws(GitHub.Failure) -> GitHub.ApiOverview { try await self.contract.meta.get() }
}

extension GitHub.Path {
    public struct Networks: Sendable {
        package let contract: GitHubContracts.API
    }
}

extension GitHub.Path {
    public var networks: GitHub.Path.Networks { .init(contract: contract) }
}
