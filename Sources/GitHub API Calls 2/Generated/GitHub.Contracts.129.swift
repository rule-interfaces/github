public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
import GitHub_API_Contracts_5
public import GitHub_Types
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path.Repos.Item {
    public struct CheckSuites: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
    }
}

extension GitHub.Path.Repos.Item {
    public var checkSuites: GitHub.Path.Repos.Item.CheckSuites { .init(contract: contract, owner: owner, repo: repo) }
}

extension GitHub.Path.Repos.Item.CheckSuites {
    public func create(headSha: Swift.String) async throws(GitHub.Failure) -> GitHub.CheckSuite {
        try await self.contract.repos.checkSuites.create(owner: self.owner, repo: self.repo, GitHubContracts5.Repos.CheckSuites.Request.Create(headSha: headSha)).body
    }

    public func createReply(headSha: Swift.String) async throws(GitHub.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, GitHub.CheckSuite> {
        try await self.contract.repos.checkSuites.create(owner: self.owner, repo: self.repo, GitHubContracts5.Repos.CheckSuites.Request.Create(headSha: headSha))
    }
}
