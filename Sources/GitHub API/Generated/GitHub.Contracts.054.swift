public import GitHub
public import GitHub_API_Calls_1
public import GitHub_API_Calls_2
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_6
public import GitHub_Types
public import GitHub_Types_1

extension GitHub.Path.Repos.Item.Issue {
    public struct Artifacts: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
        package let issueNumber: Int64
    }
}

extension GitHub.Path.Repos.Item.Issue {
    public var artifacts: GitHub.Path.Repos.Item.Issue.Artifacts { .init(contract: contract, owner: owner, repo: repo, issueNumber: issueNumber) }
}

extension GitHub.Path.Repos.Item.Issue.Artifacts {
    public func list(
        type: GitHubContracts6.Repos.Issues.Artifacts.Request.ListQuery.TypeValue? = nil,
        perPage: Int64? = nil,
        page: Int64? = nil
    ) async throws(GitHub.Failure) -> [GitHub.IssueArtifact] {
        try await self.contract.repos.issues.artifacts.list(
            owner: self.owner,
            repo: self.repo,
            issueNumber: self.issueNumber,
            GitHubContracts6.Repos.Issues.Artifacts.Request.ListQuery(type: type, perPage: perPage, page: page)
        )
    }

    public func create(name: Swift.String, body: Swift.String, type: GitHubContracts6.Repos.Issues.Artifacts.Request.Create.TypeValue? = nil) async throws(GitHub.Failure) -> GitHub.IssueArtifact {
        try await self.contract.repos.issues.artifacts.create(
            owner: self.owner,
            repo: self.repo,
            issueNumber: self.issueNumber,
            GitHubContracts6.Repos.Issues.Artifacts.Request.Create(name: name, body: body, type: type)
        )
    }
}
