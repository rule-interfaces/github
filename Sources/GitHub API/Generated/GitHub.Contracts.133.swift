public import GitHub
public import GitHub_API_Calls_1
public import GitHub_API_Contracts_10
public import GitHub_Types
public import GitHub_Types_1
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path.User {
    public struct Emails: Sendable {
        package let contract: GitHubContracts.API
    }
}

extension GitHub.Path.User {
    public var emails: GitHub.Path.User.Emails { .init(contract: contract) }
}

extension GitHub.Path.User.Emails {
    public func list(perPage: Int64? = nil, page: Int64? = nil) async throws(GitHub.Failure) -> [GitHub.Email] {
        try await self.contract.user.emails.list(GitHubContracts10.User.Emails.Request.ListQuery(perPage: perPage, page: page)).body
    }

    public func create(_ request: GitHubContracts10.User.Emails.Request.CreateBody) async throws(GitHub.Failure) -> [GitHub.Email] { try await self.contract.user.emails.create(request) }

    public func delete() async throws(GitHub.Failure) { try await self.contract.user.emails.delete() }

    public func listReply(perPage: Int64? = nil, page: Int64? = nil) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts10.User.Emails.Reply.ListHeaders, [GitHub.Email]> {
        try await self.contract.user.emails.list(GitHubContracts10.User.Emails.Request.ListQuery(perPage: perPage, page: page))
    }
}
