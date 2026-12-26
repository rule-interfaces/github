public import GitHub
public import GitHub_API_Calls_1
public import GitHub_API_Contracts_10
public import GitHub_Types
public import GitHub_Types_1
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path.User {
    public struct Orgs: Sendable {
        package let contract: GitHubContracts.API
    }
}

extension GitHub.Path.User {
    public var orgs: GitHub.Path.User.Orgs { .init(contract: contract) }
}

extension GitHub.Path.User.Orgs {
    public func list(perPage: Int64? = nil, page: Int64? = nil) async throws(GitHub.Failure) -> [GitHub.OrganizationSimple] {
        try await self.contract.user.orgs.list(GitHubContracts10.User.Orgs.Request.ListQuery(perPage: perPage, page: page)).body
    }

    public func listReply(perPage: Int64? = nil, page: Int64? = nil) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts10.User.Orgs.Reply.ListHeaders, [GitHub.OrganizationSimple]> {
        try await self.contract.user.orgs.list(GitHubContracts10.User.Orgs.Request.ListQuery(perPage: perPage, page: page))
    }
}
