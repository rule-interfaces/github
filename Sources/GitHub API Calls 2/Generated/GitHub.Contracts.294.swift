public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_7
public import GitHub_Types

extension GitHub.Path.Repos.Item {
    public struct SecurityAdvisories: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
    }
}

extension GitHub.Path.Repos.Item {
    public var securityAdvisories: GitHub.Path.Repos.Item.SecurityAdvisories { .init(contract: contract, owner: owner, repo: repo) }
}

extension GitHub.Path.Repos.Item.SecurityAdvisories {
    public func list(
        direction: GitHubContracts7.Repos.SecurityAdvisories.Request.ListQuery.Direction? = nil,
        sort: GitHubContracts7.Repos.SecurityAdvisories.Request.ListQuery.Sort? = nil,
        before: Swift.String? = nil,
        after: Swift.String? = nil,
        perPage: Int64? = nil,
        state: GitHubContracts7.Repos.SecurityAdvisories.Request.ListQuery.State? = nil
    ) async throws(GitHub.Failure) -> [GitHub.RepositoryAdvisory] {
        try await self.contract.repos.securityAdvisories.list(
            owner: self.owner,
            repo: self.repo,
            GitHubContracts7.Repos.SecurityAdvisories.Request.ListQuery(direction: direction, sort: sort, before: before, after: after, perPage: perPage, state: state)
        )
    }

    public func create(
        summary: Swift.String,
        description: Swift.String,
        vulnerabilities: [GitHubContracts7.Repos.SecurityAdvisories.Request.Create.Vulnerabilities],
        cveId: Swift.String? = nil,
        cweIds: [Swift.String]? = nil,
        credits: [GitHubContracts7.Repos.SecurityAdvisories.Request.Create.Credits]? = nil,
        severity: GitHubContracts7.Repos.SecurityAdvisories.Request.Create.Severity? = nil,
        cvssVectorString: Swift.String? = nil,
        startPrivateFork: Bool? = nil
    ) async throws(GitHub.Failure) -> GitHub.RepositoryAdvisory {
        try await self.contract.repos.securityAdvisories.create(
            owner: self.owner,
            repo: self.repo,
            GitHubContracts7.Repos.SecurityAdvisories.Request.Create(
                summary: summary,
                description: description,
                vulnerabilities: vulnerabilities,
                cveId: cveId,
                cweIds: cweIds,
                credits: credits,
                severity: severity,
                cvssVectorString: cvssVectorString,
                startPrivateFork: startPrivateFork
            )
        )
    }
}
