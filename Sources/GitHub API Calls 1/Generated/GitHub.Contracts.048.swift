public import GitHub
import GitHub_API_Contracts_9
public import GitHub_Types

extension GitHub.Path.Gists {
    public struct Item: Sendable {
        package let contract: GitHubContracts.API
        package let gistId: Swift.String
        package let sha: Swift.String
    }
}

extension GitHub.Path.Gists {
    public func callAsFunction(_ gistId: Swift.String, _ sha: Swift.String) -> GitHub.Path.Gists.Item { .init(contract: contract, gistId: gistId, sha: sha) }
}

extension GitHub.Path.Gists.Item {
    public func get() async throws(GitHub.Failure) -> GitHub.GistSimple { try await self.contract.gists.get(gistId: self.gistId, sha: self.sha) }
}
