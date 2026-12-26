public import Coder
public import GitHub
public import GitHub_API_Contracts_9
public import GitHub_Types
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3339

extension GitHub.Path {
    public struct Issues: Sendable {
        package let contract: GitHubContracts.API
    }
}

extension GitHub.Path {
    public var issues: GitHub.Path.Issues { .init(contract: contract) }
}

extension GitHub.Path.Issues {
    public func list(
        filter: GitHubContracts9.Issues.Request.ListQuery.Filter? = nil,
        state: GitHubContracts9.Issues.Request.ListQuery.State? = nil,
        labels: Swift.String? = nil,
        sort: GitHubContracts9.Issues.Request.ListQuery.Sort? = nil,
        direction: GitHubContracts9.Issues.Request.ListQuery.Direction? = nil,
        since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        collab: Bool? = nil,
        orgs: Bool? = nil,
        owned: Bool? = nil,
        pulls: Bool? = nil,
        perPage: Int64? = nil,
        page: Int64? = nil
    ) async throws(GitHub.Failure) -> [GitHub.Issue] {
        try await self.contract.issues.list(
            GitHubContracts9.Issues.Request.ListQuery(
                filter: filter,
                state: state,
                labels: labels,
                sort: sort,
                direction: direction,
                since: since,
                collab: collab,
                orgs: orgs,
                owned: owned,
                pulls: pulls,
                perPage: perPage,
                page: page
            )
        ).body
    }

    public func listReply(
        filter: GitHubContracts9.Issues.Request.ListQuery.Filter? = nil,
        state: GitHubContracts9.Issues.Request.ListQuery.State? = nil,
        labels: Swift.String? = nil,
        sort: GitHubContracts9.Issues.Request.ListQuery.Sort? = nil,
        direction: GitHubContracts9.Issues.Request.ListQuery.Direction? = nil,
        since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        collab: Bool? = nil,
        orgs: Bool? = nil,
        owned: Bool? = nil,
        pulls: Bool? = nil,
        perPage: Int64? = nil,
        page: Int64? = nil
    ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts9.Issues.Reply.ListHeaders, [GitHub.Issue]> {
        try await self.contract.issues.list(
            GitHubContracts9.Issues.Request.ListQuery(
                filter: filter,
                state: state,
                labels: labels,
                sort: sort,
                direction: direction,
                since: since,
                collab: collab,
                orgs: orgs,
                owned: owned,
                pulls: pulls,
                perPage: perPage,
                page: page
            )
        )
    }
}
