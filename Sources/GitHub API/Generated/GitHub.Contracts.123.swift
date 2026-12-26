public import GitHub
public import GitHub_API_Calls_1
public import GitHub_API_Contracts_10
public import GitHub_Types
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path.User {
    public struct Codespaces: Sendable {
        package let contract: GitHubContracts.API
    }
}

extension GitHub.Path.User {
    public var codespaces: GitHub.Path.User.Codespaces { .init(contract: contract) }
}

extension GitHub.Path.User.Codespaces {
    public func list(perPage: Int64? = nil, page: Int64? = nil, repositoryId: Int64? = nil) async throws(GitHub.Failure) -> GitHubContracts10.User.Codespaces.Reply.List {
        try await self.contract.user.codespaces.list(GitHubContracts10.User.Codespaces.Request.ListQuery(perPage: perPage, page: page, repositoryId: repositoryId))
    }

    public func create(_ request: GitHubContracts10.User.Codespaces.Request.CreateBody) async throws(GitHub.Failure) -> GitHub.Codespace {
        try await self.contract.user.codespaces.create(request).body
    }

    public func createReply(_ request: GitHubContracts10.User.Codespaces.Request.CreateBody) async throws(GitHub.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, GitHub.Codespace> {
        try await self.contract.user.codespaces.create(request)
    }
}
