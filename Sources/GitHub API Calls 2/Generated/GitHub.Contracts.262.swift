public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_7
public import GitHub_Types

extension GitHub.Path.Repos.Item {
    public struct PrivateVulnerabilityReporting: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
    }
}

extension GitHub.Path.Repos.Item {
    public var privateVulnerabilityReporting: GitHub.Path.Repos.Item.PrivateVulnerabilityReporting { .init(contract: contract, owner: owner, repo: repo) }
}

extension GitHub.Path.Repos.Item.PrivateVulnerabilityReporting {
    public func get() async throws(GitHub.Failure) -> GitHubContracts7.Repos.PrivateVulnerabilityReporting.Reply.Get {
        try await self.contract.repos.privateVulnerabilityReporting.get(owner: self.owner, repo: self.repo)
    }

    public func replace() async throws(GitHub.Failure) { try await self.contract.repos.privateVulnerabilityReporting.replace(owner: self.owner, repo: self.repo) }

    public func delete() async throws(GitHub.Failure) { try await self.contract.repos.privateVulnerabilityReporting.delete(owner: self.owner, repo: self.repo) }
}
