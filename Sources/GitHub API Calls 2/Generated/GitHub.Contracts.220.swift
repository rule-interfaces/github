public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
import GitHub_API_Contracts_6
public import GitHub_Types
public import GitHub_Types_1

extension GitHub.Path.Repos.Item.Git {
    public struct File: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
        package let fileSha: Swift.String
    }
}

extension GitHub.Path.Repos.Item.Git {
    public func file(_ fileSha: Swift.String) -> GitHub.Path.Repos.Item.Git.File { .init(contract: contract, owner: owner, repo: repo, fileSha: fileSha) }
}

extension GitHub.Path.Repos.Item.Git.File {
    public func get() async throws(GitHub.Failure) -> GitHub.Blob { try await self.contract.repos.git.blobs.get(owner: self.owner, repo: self.repo, fileSha: self.fileSha) }
}
