public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
import GitHub_API_Contracts_4
public import GitHub_Types
public import GitHub_Types_1

extension GitHub.Path.Repos.Item {
    public struct AutomatedSecurityFixes: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
    }
}

extension GitHub.Path.Repos.Item {
    public var automatedSecurityFixes: GitHub.Path.Repos.Item.AutomatedSecurityFixes { .init(contract: contract, owner: owner, repo: repo) }
}

extension GitHub.Path.Repos.Item.AutomatedSecurityFixes {
    public func get() async throws(GitHub.Failure) -> GitHub.CheckAutomatedSecurityFixes { try await self.contract.repos.automatedSecurityFixes.get(owner: self.owner, repo: self.repo) }

    public func replace() async throws(GitHub.Failure) { try await self.contract.repos.automatedSecurityFixes.replace(owner: self.owner, repo: self.repo) }

    public func delete() async throws(GitHub.Failure) { try await self.contract.repos.automatedSecurityFixes.delete(owner: self.owner, repo: self.repo) }
}
