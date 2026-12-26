public import GitHub
public import GitHub_API_Calls_1
public import GitHub_API_Calls_2
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_6
public import GitHub_Types
public import GitHub_Types_1

extension GitHub.Path.Repos.Item.Issue {
    public struct Artifact: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
        package let issueNumber: Int64
        package let artifactNumber: Int64
    }
}

extension GitHub.Path.Repos.Item.Issue {
    public func artifact(_ artifactNumber: Int64) -> GitHub.Path.Repos.Item.Issue.Artifact {
        .init(contract: contract, owner: owner, repo: repo, issueNumber: issueNumber, artifactNumber: artifactNumber)
    }
}

extension GitHub.Path.Repos.Item.Issue.Artifact {
    public func get(perPage: Int64? = nil, page: Int64? = nil) async throws(GitHub.Failure) -> GitHubContracts6.Repos.Issues.Artifacts.Reply.Get {
        try await self.contract.repos.issues.artifacts.get(
            owner: self.owner,
            repo: self.repo,
            issueNumber: self.issueNumber,
            artifactNumber: self.artifactNumber,
            GitHubContracts6.Repos.Issues.Artifacts.Request.GetQuery(perPage: perPage, page: page)
        )
    }

    public func update(name: Swift.String? = nil, body: Swift.String? = nil) async throws(GitHub.Failure) -> GitHub.IssueArtifact {
        try await self.contract.repos.issues.artifacts.update(
            owner: self.owner,
            repo: self.repo,
            issueNumber: self.issueNumber,
            artifactNumber: self.artifactNumber,
            GitHubContracts6.Repos.Issues.Artifacts.Request.Update(name: name, body: body)
        )
    }

    public func delete() async throws(GitHub.Failure) {
        try await self.contract.repos.issues.artifacts.delete(owner: self.owner, repo: self.repo, issueNumber: self.issueNumber, artifactNumber: self.artifactNumber)
    }
}
