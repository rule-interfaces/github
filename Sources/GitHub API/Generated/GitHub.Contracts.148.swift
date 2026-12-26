public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_10
public import GitHub_Types
public import GitHub_Types_2
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path.User.Memberships {
    public struct Org: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
    }
}

extension GitHub.Path.User.Memberships {
    public func org(_ org: Swift.String) -> GitHub.Path.User.Memberships.Org { .init(contract: contract, org: org) }
}

extension GitHub.Path.User.Memberships.Org {
    public func get() async throws(GitHub.Failure) -> GitHub.OrgMembership { try await self.contract.user.memberships.orgs.get(org: self.org) }

    public func update() async throws(GitHub.Failure) -> GitHub.OrgMembership {
        try await self.contract.user.memberships.orgs.update(org: self.org, GitHubContracts10.User.Memberships.Orgs.Request.Update()).body
    }

    public func updateReply() async throws(GitHub.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, GitHub.OrgMembership> {
        try await self.contract.user.memberships.orgs.update(org: self.org, GitHubContracts10.User.Memberships.Orgs.Request.Update())
    }
}
