public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_4
public import GitHub_Types
public import GitHub_Types_1
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path.Repos.Item {
    public struct Autolinks: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
    }
}

extension GitHub.Path.Repos.Item {
    public var autolinks: GitHub.Path.Repos.Item.Autolinks { .init(contract: contract, owner: owner, repo: repo) }
}

extension GitHub.Path.Repos.Item.Autolinks {
    public func list() async throws(GitHub.Failure) -> [GitHub.Autolink] { try await self.contract.repos.autolinks.list(owner: self.owner, repo: self.repo) }

    public func create(keyPrefix: Swift.String, urlTemplate: Swift.String, isAlphanumeric: Bool? = nil) async throws(GitHub.Failure) -> GitHub.Autolink {
        try await self.contract.repos.autolinks.create(
            owner: self.owner,
            repo: self.repo,
            GitHubContracts4.Repos.Autolinks.Request.Create(keyPrefix: keyPrefix, urlTemplate: urlTemplate, isAlphanumeric: isAlphanumeric)
        ).body
    }

    public func createReply(
        keyPrefix: Swift.String,
        urlTemplate: Swift.String,
        isAlphanumeric: Bool? = nil
    ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts4.Repos.Autolinks.Reply.CreateHeaders, GitHub.Autolink> {
        try await self.contract.repos.autolinks.create(
            owner: self.owner,
            repo: self.repo,
            GitHubContracts4.Repos.Autolinks.Request.Create(keyPrefix: keyPrefix, urlTemplate: urlTemplate, isAlphanumeric: isAlphanumeric)
        )
    }
}
