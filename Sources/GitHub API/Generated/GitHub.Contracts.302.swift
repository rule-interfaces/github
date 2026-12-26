public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_9
public import GitHub_Types

extension GitHub.Path.Gist {
    public struct Star: Sendable {
        package let contract: GitHubContracts.API
        package let gistId: Swift.String
    }
}

extension GitHub.Path.Gist {
    public var star: GitHub.Path.Gist.Star { .init(contract: contract, gistId: gistId) }
}

extension GitHub.Path.Gist.Star {
    public func get() async throws(GitHub.Failure) { try await self.contract.gists.star.get(gistId: self.gistId) }

    public func replace() async throws(GitHub.Failure) { try await self.contract.gists.star.replace(gistId: self.gistId) }

    public func delete() async throws(GitHub.Failure) { try await self.contract.gists.star.delete(gistId: self.gistId) }
}
