public import GitHub
public import GitHub_API_Calls_1
public import GitHub_API_Calls_2
import GitHub_API_Contracts_12
import GitHub_API_Contracts_7
public import GitHub_Types
public import GitHub_Types_1

extension GitHub.Path.Repos.Item.Pull {
    public struct Artifacts: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
        package let pullNumber: Int64
    }
}

extension GitHub.Path.Repos.Item.Pull {
    public var artifacts: GitHub.Path.Repos.Item.Pull.Artifacts { .init(contract: contract, owner: owner, repo: repo, pullNumber: pullNumber) }
}

extension GitHub.Path.Repos.Item.Pull.Artifacts {
    public func list(commitOid: Swift.String? = nil, page: Int64? = nil, perPage: Int64? = nil) async throws(GitHub.Failure) -> [GitHub.PullRequestArtifact] {
        try await self.contract.repos.pulls.artifacts.list(
            owner: self.owner,
            repo: self.repo,
            pullNumber: self.pullNumber,
            GitHubContracts7.Repos.Pulls.Artifacts.Request.ListQuery(commitOid: commitOid, page: page, perPage: perPage)
        )
    }
}
