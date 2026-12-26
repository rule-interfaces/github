public import GitHub
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_3
public import GitHub_Types
public import GitHub_Types_2
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path.Orgs.Item {
    public struct PublicMembers: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
    }
}

extension GitHub.Path.Orgs.Item {
    public var publicMembers: GitHub.Path.Orgs.Item.PublicMembers { .init(contract: contract, org: org) }
}

extension GitHub.Path.Orgs.Item.PublicMembers {
    public func list(perPage: Int64? = nil, page: Int64? = nil) async throws(GitHub.Failure) -> [GitHub.SimpleUser] {
        try await self.contract.orgs.publicMembers.list(org: self.org, GitHubContracts3.Orgs.PublicMembers.Request.ListQuery(perPage: perPage, page: page)).body
    }

    public func listReply(perPage: Int64? = nil, page: Int64? = nil) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts3.Orgs.PublicMembers.Reply.ListHeaders, [GitHub.SimpleUser]> {
        try await self.contract.orgs.publicMembers.list(org: self.org, GitHubContracts3.Orgs.PublicMembers.Request.ListQuery(perPage: perPage, page: page))
    }
}
