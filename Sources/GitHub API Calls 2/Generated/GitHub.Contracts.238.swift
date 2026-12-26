public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
import GitHub_API_Contracts_6
public import GitHub_Types
public import GitHub_Types_1

extension GitHub.Path.Repos.Item {
    public struct IssueTypes: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
    }
}

extension GitHub.Path.Repos.Item {
    public var issueTypes: GitHub.Path.Repos.Item.IssueTypes { .init(contract: contract, owner: owner, repo: repo) }
}

extension GitHub.Path.Repos.Item.IssueTypes {
    public func list() async throws(GitHub.Failure) -> [GitHub.IssueType?] { try await self.contract.repos.issueTypes.list(owner: self.owner, repo: self.repo) }
}
