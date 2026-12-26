public import GitHub
public import GitHub_API_Calls_1
public import GitHub_API_Calls_2
import GitHub_API_Contracts_12
import GitHub_API_Contracts_7
public import GitHub_Types
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path.Repos.Item {
    public struct VulnerabilityAlerts: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
    }
}

extension GitHub.Path.Repos.Item {
    public var vulnerabilityAlerts: GitHub.Path.Repos.Item.VulnerabilityAlerts { .init(contract: contract, owner: owner, repo: repo) }
}

extension GitHub.Path.Repos.Item.VulnerabilityAlerts {
    public func get() async throws(GitHub.Failure) { try await self.contract.repos.vulnerabilityAlerts.get(owner: self.owner, repo: self.repo) }

    public func replace() async throws(GitHub.Failure) { _ = try await self.contract.repos.vulnerabilityAlerts.replace(owner: self.owner, repo: self.repo) }

    public func delete() async throws(GitHub.Failure) { try await self.contract.repos.vulnerabilityAlerts.delete(owner: self.owner, repo: self.repo) }

    public func replaceReply() async throws(GitHub.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, HTTP.Reply.Nothing> {
        try await self.contract.repos.vulnerabilityAlerts.replace(owner: self.owner, repo: self.repo)
    }
}
