public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_4
public import GitHub_Types
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path.Repos.Item.Actions {
    public struct ArchiveFormat: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
        package let artifactId: Int64
        package let archiveFormat: Swift.String
    }
}

extension GitHub.Path.Repos.Item.Actions {
    public func archiveFormat(_ artifactId: Int64, _ archiveFormat: Swift.String) -> GitHub.Path.Repos.Item.Actions.ArchiveFormat {
        .init(contract: contract, owner: owner, repo: repo, artifactId: artifactId, archiveFormat: archiveFormat)
    }
}

extension GitHub.Path.Repos.Item.Actions.ArchiveFormat {
    public func get() async throws(GitHub.Failure) {
        _ = try await self.contract.repos.actions.artifacts.get(owner: self.owner, repo: self.repo, artifactId: self.artifactId, archiveFormat: self.archiveFormat)
    }

    public func getReply() async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts4.Repos.Actions.Artifacts.Reply.GetOwnerRepoArtifactIdArchiveFormatHeaders, HTTP.Reply.Nothing> {
        try await self.contract.repos.actions.artifacts.get(owner: self.owner, repo: self.repo, artifactId: self.artifactId, archiveFormat: self.archiveFormat)
    }
}
