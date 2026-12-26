public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_7
public import GitHub_Types

extension GitHub.Path.Repos.Item.SecurityAdvisories {
    public struct Reports: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
    }
}

extension GitHub.Path.Repos.Item.SecurityAdvisories {
    public var reports: GitHub.Path.Repos.Item.SecurityAdvisories.Reports { .init(contract: contract, owner: owner, repo: repo) }
}

extension GitHub.Path.Repos.Item.SecurityAdvisories.Reports {
    public func create(
        summary: Swift.String,
        description: Swift.String,
        vulnerabilities: [GitHubContracts7.Repos.SecurityAdvisories.Reports.Request.Create.Vulnerabilities]? = nil,
        cweIds: [Swift.String]? = nil,
        severity: GitHubContracts7.Repos.SecurityAdvisories.Reports.Request.Create.Severity? = nil,
        cvssVectorString: Swift.String? = nil,
        startPrivateFork: Bool? = nil
    ) async throws(GitHub.Failure) -> GitHub.RepositoryAdvisory {
        try await self.contract.repos.securityAdvisories.reports.create(
            owner: self.owner,
            repo: self.repo,
            GitHubContracts7.Repos.SecurityAdvisories.Reports.Request.Create(
                summary: summary,
                description: description,
                vulnerabilities: vulnerabilities,
                cweIds: cweIds,
                severity: severity,
                cvssVectorString: cvssVectorString,
                startPrivateFork: startPrivateFork
            )
        )
    }
}
