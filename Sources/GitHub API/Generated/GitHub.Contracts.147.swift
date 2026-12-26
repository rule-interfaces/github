public import GitHub
public import GitHub_API_Calls_1
public import GitHub_API_Contracts_10
public import GitHub_Types
public import GitHub_Types_2
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path.User.Memberships {
    public struct Orgs: Sendable {
        package let contract: GitHubContracts.API
    }
}

extension GitHub.Path.User.Memberships {
    public var orgs: GitHub.Path.User.Memberships.Orgs { .init(contract: contract) }
}

extension GitHub.Path.User.Memberships.Orgs {
    public func list(state: GitHubContracts10.User.Memberships.Orgs.Request.ListQuery.State? = nil, perPage: Int64? = nil, page: Int64? = nil) async throws(GitHub.Failure) -> [GitHub.OrgMembership] {
        try await self.contract.user.memberships.orgs.list(GitHubContracts10.User.Memberships.Orgs.Request.ListQuery(state: state, perPage: perPage, page: page)).body
    }

    public func listReply(
        state: GitHubContracts10.User.Memberships.Orgs.Request.ListQuery.State? = nil,
        perPage: Int64? = nil,
        page: Int64? = nil
    ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts10.User.Memberships.Orgs.Reply.ListHeaders, [GitHub.OrgMembership]> {
        try await self.contract.user.memberships.orgs.list(GitHubContracts10.User.Memberships.Orgs.Request.ListQuery(state: state, perPage: perPage, page: page))
    }
}
