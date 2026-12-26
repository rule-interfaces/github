public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_5
public import GitHub_Types
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path.Repos.Item.Dependabot {
    public struct Secrets: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
    }
}

extension GitHub.Path.Repos.Item.Dependabot {
    public var secrets: GitHub.Path.Repos.Item.Dependabot.Secrets { .init(contract: contract, owner: owner, repo: repo) }
}

extension GitHub.Path.Repos.Item.Dependabot.Secrets {
    public func list(perPage: Int64? = nil, page: Int64? = nil) async throws(GitHub.Failure) -> GitHubContracts5.Repos.Dependabot.Secrets.Reply.List {
        try await self.contract.repos.dependabot.secrets.list(owner: self.owner, repo: self.repo, GitHubContracts5.Repos.Dependabot.Secrets.Request.ListQuery(perPage: perPage, page: page)).body
    }

    public func listReply(
        perPage: Int64? = nil,
        page: Int64? = nil
    ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts5.Repos.Dependabot.Secrets.Reply.ListHeaders, GitHubContracts5.Repos.Dependabot.Secrets.Reply.List> {
        try await self.contract.repos.dependabot.secrets.list(owner: self.owner, repo: self.repo, GitHubContracts5.Repos.Dependabot.Secrets.Request.ListQuery(perPage: perPage, page: page))
    }
}
