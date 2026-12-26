public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
import GitHub_API_Contracts_7
public import GitHub_Types

extension GitHub.Path.Repos.Item.Rules {
    public struct Branch: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
        package let branch: Swift.String
    }
}

extension GitHub.Path.Repos.Item.Rules {
    public func branch(_ branch: Swift.String) -> GitHub.Path.Repos.Item.Rules.Branch { .init(contract: contract, owner: owner, repo: repo, branch: branch) }
}

extension GitHub.Path.Repos.Item.Rules.Branch {
    public func list(perPage: Int64? = nil, page: Int64? = nil) async throws(GitHub.Failure) -> [GitHub.RepositoryRuleDetailed] {
        try await self.contract.repos.rules.branches.list(
            owner: self.owner,
            repo: self.repo,
            branch: self.branch,
            GitHubContracts7.Repos.Rules.Branches.Request.ListQuery(perPage: perPage, page: page)
        )
    }
}
