public import GitHub
public import GitHub_API_Calls_1
public import GitHub_API_Calls_2
import GitHub_API_Contracts_12
import GitHub_API_Contracts_6
public import GitHub_Types
public import GitHub_Types_1

extension GitHub.Path.Repos.Item.Issue.Labels {
    public struct Item: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
        package let issueNumber: Int64
        package let name: Swift.String
    }
}

extension GitHub.Path.Repos.Item.Issue.Labels {
    public func callAsFunction(_ name: Swift.String) -> GitHub.Path.Repos.Item.Issue.Labels.Item { .init(contract: contract, owner: owner, repo: repo, issueNumber: issueNumber, name: name) }
}

extension GitHub.Path.Repos.Item.Issue.Labels.Item {
    public func delete() async throws(GitHub.Failure) -> [GitHub.Label] {
        try await self.contract.repos.issues.labels.delete(owner: self.owner, repo: self.repo, issueNumber: self.issueNumber, name: self.name)
    }
}
