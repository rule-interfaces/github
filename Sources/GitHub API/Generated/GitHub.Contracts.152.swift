public import GitHub
public import GitHub_API_Calls_1
public import GitHub_API_Contracts_10
public import GitHub_Types
public import GitHub_Types_1
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path.User {
    public struct PublicEmails: Sendable {
        package let contract: GitHubContracts.API
    }
}

extension GitHub.Path.User {
    public var publicEmails: GitHub.Path.User.PublicEmails { .init(contract: contract) }
}

extension GitHub.Path.User.PublicEmails {
    public func list(perPage: Int64? = nil, page: Int64? = nil) async throws(GitHub.Failure) -> [GitHub.Email] {
        try await self.contract.user.publicEmails.list(GitHubContracts10.User.PublicEmails.Request.ListQuery(perPage: perPage, page: page)).body
    }

    public func listReply(perPage: Int64? = nil, page: Int64? = nil) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts10.User.PublicEmails.Reply.ListHeaders, [GitHub.Email]> {
        try await self.contract.user.publicEmails.list(GitHubContracts10.User.PublicEmails.Request.ListQuery(perPage: perPage, page: page))
    }
}
