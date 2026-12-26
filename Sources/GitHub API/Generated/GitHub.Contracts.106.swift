public import GitHub
public import GitHub_API_Calls_1
public import GitHub_API_Calls_2
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_7
public import GitHub_Types
public import JSON

extension GitHub.Path.Repos.Item {
    public struct Ghsa: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
        package let ghsaId: Swift.String
    }
}

extension GitHub.Path.Repos.Item {
    public func ghsa(_ ghsaId: Swift.String) -> GitHub.Path.Repos.Item.Ghsa { .init(contract: contract, owner: owner, repo: repo, ghsaId: ghsaId) }
}

extension GitHub.Path.Repos.Item.Ghsa {
    public func get() async throws(GitHub.Failure) -> GitHub.RepositoryAdvisory { try await self.contract.repos.securityAdvisories.get(owner: self.owner, repo: self.repo, ghsaId: self.ghsaId) }

    public func update(
        summary: Swift.String? = nil,
        description: Swift.String? = nil,
        cveId: Swift.String? = nil,
        vulnerabilities: [GitHubContracts7.Repos.SecurityAdvisories.Request.Update.Vulnerabilities]? = nil,
        cweIds: [Swift.String]? = nil,
        credits: [GitHubContracts7.Repos.SecurityAdvisories.Request.Update.Credits]? = nil,
        severity: GitHubContracts7.Repos.SecurityAdvisories.Request.Update.Severity? = nil,
        cvssVectorString: Swift.String? = nil,
        state: GitHubContracts7.Repos.SecurityAdvisories.Request.Update.State? = nil,
        collaboratingUsers: [Swift.String]? = nil,
        collaboratingTeams: [Swift.String]? = nil
    ) async throws(GitHub.Failure) -> GitHub.RepositoryAdvisory {
        try await self.contract.repos.securityAdvisories.update(
            owner: self.owner,
            repo: self.repo,
            ghsaId: self.ghsaId,
            GitHubContracts7.Repos.SecurityAdvisories.Request.Update(
                summary: summary,
                description: description,
                cveId: cveId,
                vulnerabilities: vulnerabilities,
                cweIds: cweIds,
                credits: credits,
                severity: severity,
                cvssVectorString: cvssVectorString,
                state: state,
                collaboratingUsers: collaboratingUsers,
                collaboratingTeams: collaboratingTeams
            )
        )
    }

    public func cve() async throws(GitHub.Failure) -> JSON { try await self.contract.repos.securityAdvisories.cve(owner: self.owner, repo: self.repo, ghsaId: self.ghsaId) }

    public func forks() async throws(GitHub.Failure) -> GitHub.FullRepository { try await self.contract.repos.securityAdvisories.forks(owner: self.owner, repo: self.repo, ghsaId: self.ghsaId) }
}
