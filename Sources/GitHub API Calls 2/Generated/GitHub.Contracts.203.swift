public import Coder
public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_5
public import GitHub_Types
public import GitHub_Types_2
public import IETF_RFC_3339

extension GitHub.Path.Repos.Item.DependencyGraph {
    public struct Snapshots: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
    }
}

extension GitHub.Path.Repos.Item.DependencyGraph {
    public var snapshots: GitHub.Path.Repos.Item.DependencyGraph.Snapshots { .init(contract: contract, owner: owner, repo: repo) }
}

extension GitHub.Path.Repos.Item.DependencyGraph.Snapshots {
    public func create(
        version: Int64,
        job: GitHubContracts5.Repos.DependencyGraph.Snapshots.Request.Create.Job,
        sha: Swift.String,
        ref: Swift.String,
        detector: GitHubContracts5.Repos.DependencyGraph.Snapshots.Request.Create.Detector,
        scanned: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
        metadata: [Swift.String: GitHubContracts5.Repos.DependencyGraph.Snapshots.Request.Create.Metadata]? = nil,
        manifests: [Swift.String: GitHub.Manifest]? = nil
    ) async throws(GitHub.Failure) -> GitHubContracts5.Repos.DependencyGraph.Snapshots.Reply.Create {
        try await self.contract.repos.dependencyGraph.snapshots.create(
            owner: self.owner,
            repo: self.repo,
            GitHubContracts5.Repos.DependencyGraph.Snapshots.Request.Create(
                version: version,
                job: job,
                sha: sha,
                ref: ref,
                detector: detector,
                scanned: scanned,
                metadata: metadata,
                manifests: manifests
            )
        )
    }
}
