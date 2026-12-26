public import GitHub
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_3
public import GitHub_Types
public import GitHub_Types_2
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path.Orgs.Item {
    public struct OutsideCollaborators: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
    }
}

extension GitHub.Path.Orgs.Item {
    public var outsideCollaborators: GitHub.Path.Orgs.Item.OutsideCollaborators { .init(contract: contract, org: org) }
}

extension GitHub.Path.Orgs.Item.OutsideCollaborators {
    public func list(
        filter: GitHubContracts3.Orgs.OutsideCollaborators.Request.ListQuery.Filter? = nil,
        perPage: Int64? = nil,
        page: Int64? = nil
    ) async throws(GitHub.Failure) -> [GitHub.SimpleUser] {
        try await self.contract.orgs.outsideCollaborators.list(org: self.org, GitHubContracts3.Orgs.OutsideCollaborators.Request.ListQuery(filter: filter, perPage: perPage, page: page)).body
    }

    public func listReply(
        filter: GitHubContracts3.Orgs.OutsideCollaborators.Request.ListQuery.Filter? = nil,
        perPage: Int64? = nil,
        page: Int64? = nil
    ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts3.Orgs.OutsideCollaborators.Reply.ListHeaders, [GitHub.SimpleUser]> {
        try await self.contract.orgs.outsideCollaborators.list(org: self.org, GitHubContracts3.Orgs.OutsideCollaborators.Request.ListQuery(filter: filter, perPage: perPage, page: page))
    }
}
