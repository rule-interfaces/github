public import Coder
public import GitHub
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_2
public import GitHub_Types
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3339

extension GitHub.Path.Orgs.Item {
    public struct Issues: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
    }
}

extension GitHub.Path.Orgs.Item {
    public var issues: GitHub.Path.Orgs.Item.Issues { .init(contract: contract, org: org) }
}

extension GitHub.Path.Orgs.Item.Issues {
    public func list(
        filter: GitHubContracts2.Orgs.Issues.Request.ListQuery.Filter? = nil,
        state: GitHubContracts2.Orgs.Issues.Request.ListQuery.State? = nil,
        labels: Swift.String? = nil,
        type: Swift.String? = nil,
        sort: GitHubContracts2.Orgs.Issues.Request.ListQuery.Sort? = nil,
        direction: GitHubContracts2.Orgs.Issues.Request.ListQuery.Direction? = nil,
        since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        perPage: Int64? = nil,
        page: Int64? = nil
    ) async throws(GitHub.Failure) -> [GitHub.Issue] {
        try await self.contract.orgs.issues.list(
            org: self.org,
            GitHubContracts2.Orgs.Issues.Request.ListQuery(filter: filter, state: state, labels: labels, type: type, sort: sort, direction: direction, since: since, perPage: perPage, page: page)
        ).body
    }

    public func listReply(
        filter: GitHubContracts2.Orgs.Issues.Request.ListQuery.Filter? = nil,
        state: GitHubContracts2.Orgs.Issues.Request.ListQuery.State? = nil,
        labels: Swift.String? = nil,
        type: Swift.String? = nil,
        sort: GitHubContracts2.Orgs.Issues.Request.ListQuery.Sort? = nil,
        direction: GitHubContracts2.Orgs.Issues.Request.ListQuery.Direction? = nil,
        since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        perPage: Int64? = nil,
        page: Int64? = nil
    ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts2.Orgs.Issues.Reply.ListHeaders, [GitHub.Issue]> {
        try await self.contract.orgs.issues.list(
            org: self.org,
            GitHubContracts2.Orgs.Issues.Request.ListQuery(filter: filter, state: state, labels: labels, type: type, sort: sort, direction: direction, since: since, perPage: perPage, page: page)
        )
    }
}
