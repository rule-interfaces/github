public import GitHub
public import GitHub_API_Calls_1
public import GitHub_API_Calls_2
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_6
public import GitHub_Types

extension GitHub.Path.Repos.Item.Issue {
    public struct Lock: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
        package let issueNumber: Int64
    }
}

extension GitHub.Path.Repos.Item.Issue {
    public var lock: GitHub.Path.Repos.Item.Issue.Lock { .init(contract: contract, owner: owner, repo: repo, issueNumber: issueNumber) }
}

extension GitHub.Path.Repos.Item.Issue.Lock {
    public func replace(lockReason: GitHubContracts6.Repos.Issues.Lock.Request.Replace.LockReason? = nil) async throws(GitHub.Failure) {
        try await self.contract.repos.issues.lock.replace(owner: self.owner, repo: self.repo, issueNumber: self.issueNumber, GitHubContracts6.Repos.Issues.Lock.Request.Replace(lockReason: lockReason))
    }

    public func delete() async throws(GitHub.Failure) { try await self.contract.repos.issues.lock.delete(owner: self.owner, repo: self.repo, issueNumber: self.issueNumber) }
}
