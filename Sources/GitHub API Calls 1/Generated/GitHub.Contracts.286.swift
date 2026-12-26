public import GitHub
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_3
public import GitHub_Types
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path.Orgs.Item.PrivateRegistries {
    public struct PublicKey: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
    }
}

extension GitHub.Path.Orgs.Item.PrivateRegistries {
    public var publicKey: GitHub.Path.Orgs.Item.PrivateRegistries.PublicKey { .init(contract: contract, org: org) }
}

extension GitHub.Path.Orgs.Item.PrivateRegistries.PublicKey {
    public func get() async throws(GitHub.Failure) -> GitHubContracts3.Orgs.PrivateRegistries.PublicKey.Reply.Get { try await self.contract.orgs.privateRegistries.publicKey.get(org: self.org).body }

    public func getReply() async throws(GitHub.Failure)
        -> HTTP.Reply.Message<GitHubContracts3.Orgs.PrivateRegistries.PublicKey.Reply.GetHeaders, GitHubContracts3.Orgs.PrivateRegistries.PublicKey.Reply.Get>
    {
        try await self.contract.orgs.privateRegistries.publicKey.get(org: self.org)
    }
}
