public import GitHub
import GitHub_API_Contracts_12
import GitHub_API_Contracts_3
public import GitHub_Types
public import HTTP
public import HTTP_Router_Reply
public import JSON

extension GitHub.Path.Orgs.Item.OutsideCollaborators {
    public struct Item: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
        package let username: Swift.String
    }
}

extension GitHub.Path.Orgs.Item.OutsideCollaborators {
    public func callAsFunction(_ username: Swift.String) -> GitHub.Path.Orgs.Item.OutsideCollaborators.Item { .init(contract: contract, org: org, username: username) }
}

extension GitHub.Path.Orgs.Item.OutsideCollaborators.Item {
    public func replace(async: Bool? = nil) async throws(GitHub.Failure) -> JSON? {
        try await self.contract.orgs.outsideCollaborators.replace(org: self.org, username: self.username, GitHubContracts3.Orgs.OutsideCollaborators.Request.Replace(async: async)).body
    }

    public func delete() async throws(GitHub.Failure) { try await self.contract.orgs.outsideCollaborators.delete(org: self.org, username: self.username) }

    public func replaceReply(async: Bool? = nil) async throws(GitHub.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, JSON?> {
        try await self.contract.orgs.outsideCollaborators.replace(org: self.org, username: self.username, GitHubContracts3.Orgs.OutsideCollaborators.Request.Replace(async: async))
    }
}
