public import GitHub
public import GitHub_API_Calls_1
public import GitHub_API_Contracts_10
public import GitHub_Types
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path.Users.Item {
    public struct ProjectsV2: Sendable {
        package let contract: GitHubContracts.API
        package let username: Swift.String
    }
}

extension GitHub.Path.Users.Item {
    public var projectsV2: GitHub.Path.Users.Item.ProjectsV2 { .init(contract: contract, username: username) }
}

extension GitHub.Path.Users.Item.ProjectsV2 {
    public func list(q: Swift.String? = nil, before: Swift.String? = nil, after: Swift.String? = nil, perPage: Int64? = nil) async throws(GitHub.Failure) -> [GitHub.ProjectsV2] {
        try await self.contract.users.projectsV2.list(username: self.username, GitHubContracts10.Users.ProjectsV2.Request.ListQuery(q: q, before: before, after: after, perPage: perPage)).body
    }

    public func listReply(
        q: Swift.String? = nil,
        before: Swift.String? = nil,
        after: Swift.String? = nil,
        perPage: Int64? = nil
    ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts10.Users.ProjectsV2.Reply.ListHeaders, [GitHub.ProjectsV2]> {
        try await self.contract.users.projectsV2.list(username: self.username, GitHubContracts10.Users.ProjectsV2.Request.ListQuery(q: q, before: before, after: after, perPage: perPage))
    }
}
