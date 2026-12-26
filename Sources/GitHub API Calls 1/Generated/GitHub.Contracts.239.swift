public import GitHub
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_2
public import GitHub_Types
public import GitHub_Types_2
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path.Orgs.Item {
    public struct FailedInvitations: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
    }
}

extension GitHub.Path.Orgs.Item {
    public var failedInvitations: GitHub.Path.Orgs.Item.FailedInvitations { .init(contract: contract, org: org) }
}

extension GitHub.Path.Orgs.Item.FailedInvitations {
    public func list(perPage: Int64? = nil, page: Int64? = nil) async throws(GitHub.Failure) -> [GitHub.OrganizationInvitation] {
        try await self.contract.orgs.failedInvitations.list(org: self.org, GitHubContracts2.Orgs.FailedInvitations.Request.ListQuery(perPage: perPage, page: page)).body
    }

    public func listReply(
        perPage: Int64? = nil,
        page: Int64? = nil
    ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts2.Orgs.FailedInvitations.Reply.ListHeaders, [GitHub.OrganizationInvitation]> {
        try await self.contract.orgs.failedInvitations.list(org: self.org, GitHubContracts2.Orgs.FailedInvitations.Request.ListQuery(perPage: perPage, page: page))
    }
}
