public import GitHub
public import GitHub_API_Calls_1
public import GitHub_API_Calls_2
import GitHub_API_Contracts_12
import GitHub_API_Contracts_6
public import GitHub_Types

extension GitHub.Path.Repos.Item.Issue {
    public struct Parent: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
        package let issueNumber: Int64
    }
}

extension GitHub.Path.Repos.Item.Issue {
    public var parent: GitHub.Path.Repos.Item.Issue.Parent { .init(contract: contract, owner: owner, repo: repo, issueNumber: issueNumber) }
}

extension GitHub.Path.Repos.Item.Issue.Parent {
    public func get() async throws(GitHub.Failure) -> GitHub.Issue { try await self.contract.repos.issues.parent.get(owner: self.owner, repo: self.repo, issueNumber: self.issueNumber) }
}
