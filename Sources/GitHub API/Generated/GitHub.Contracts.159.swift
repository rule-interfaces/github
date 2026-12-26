public import GitHub
public import GitHub_API_Calls_1
public import GitHub_API_Contracts_10
public import GitHub_Types
public import GitHub_Types_2
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path.User {
    public struct Teams: Sendable {
        package let contract: GitHubContracts.API
    }
}

extension GitHub.Path.User {
    public var teams: GitHub.Path.User.Teams { .init(contract: contract) }
}

extension GitHub.Path.User.Teams {
    public func list(perPage: Int64? = nil, page: Int64? = nil) async throws(GitHub.Failure) -> [GitHub.TeamFull] {
        try await self.contract.user.teams.list(GitHubContracts10.User.Teams.Request.ListQuery(perPage: perPage, page: page)).body
    }

    public func listReply(perPage: Int64? = nil, page: Int64? = nil) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts10.User.Teams.Reply.ListHeaders, [GitHub.TeamFull]> {
        try await self.contract.user.teams.list(GitHubContracts10.User.Teams.Request.ListQuery(perPage: perPage, page: page))
    }
}
