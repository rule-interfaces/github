public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
import GitHub_API_Contracts_5
public import GitHub_Types

extension GitHub.Path.Repos.Item.Commits.Item {
    public struct Status: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
        package let ref: Swift.String
    }
}

extension GitHub.Path.Repos.Item.Commits.Item {
    public var status: GitHub.Path.Repos.Item.Commits.Item.Status { .init(contract: contract, owner: owner, repo: repo, ref: ref) }
}

extension GitHub.Path.Repos.Item.Commits.Item.Status {
    public func list(perPage: Int64? = nil, page: Int64? = nil) async throws(GitHub.Failure) -> GitHub.CombinedCommitStatus {
        try await self.contract.repos.commits.status.list(owner: self.owner, repo: self.repo, ref: self.ref, GitHubContracts5.Repos.Commits.Status.Request.ListQuery(perPage: perPage, page: page))
    }
}
