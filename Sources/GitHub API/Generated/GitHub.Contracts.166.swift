public import GitHub
public import GitHub_API_Calls_1
public import GitHub_API_Contracts_10
public import GitHub_Types
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path.User.Installation {
    public struct Repositories: Sendable {
        package let contract: GitHubContracts.API
        package let installationId: Int64
    }
}

extension GitHub.Path.User.Installation {
    public var repositories: GitHub.Path.User.Installation.Repositories { .init(contract: contract, installationId: installationId) }
}

extension GitHub.Path.User.Installation.Repositories {
    public func list(perPage: Int64? = nil, page: Int64? = nil) async throws(GitHub.Failure) -> GitHubContracts10.User.Installations.Repositories.Reply.List {
        try await self.contract.user.installations.repositories.list(
            installationId: self.installationId,
            GitHubContracts10.User.Installations.Repositories.Request.ListQuery(perPage: perPage, page: page)
        ).body
    }

    public func listReply(
        perPage: Int64? = nil,
        page: Int64? = nil
    ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts10.User.Installations.Repositories.Reply.ListHeaders, GitHubContracts10.User.Installations.Repositories.Reply.List> {
        try await self.contract.user.installations.repositories.list(
            installationId: self.installationId,
            GitHubContracts10.User.Installations.Repositories.Request.ListQuery(perPage: perPage, page: page)
        )
    }
}
