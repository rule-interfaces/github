public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_5
public import GitHub_Types
public import GitHub_Types_2

extension GitHub.Path.Repos.Item.CodeQuality {
    public struct Findings: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
    }
}

extension GitHub.Path.Repos.Item.CodeQuality {
    public var findings: GitHub.Path.Repos.Item.CodeQuality.Findings { .init(contract: contract, owner: owner, repo: repo) }
}

extension GitHub.Path.Repos.Item.CodeQuality.Findings {
    public func list(
        perPage: Int64? = nil,
        direction: GitHubContracts5.Repos.CodeQuality.Findings.Request.ListQuery.Direction? = nil,
        before: Swift.String? = nil,
        after: Swift.String? = nil,
        state: GitHubContracts5.Repos.CodeQuality.Findings.Request.ListQuery.State? = nil
    ) async throws(GitHub.Failure) -> [GitHub.CodeQualityFinding] {
        try await self.contract.repos.codeQuality.findings.list(
            owner: self.owner,
            repo: self.repo,
            GitHubContracts5.Repos.CodeQuality.Findings.Request.ListQuery(perPage: perPage, direction: direction, before: before, after: after, state: state)
        )
    }
}
