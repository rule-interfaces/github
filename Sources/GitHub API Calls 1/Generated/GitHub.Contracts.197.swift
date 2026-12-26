public import GitHub
import GitHub_API_Contracts_12
import GitHub_API_Contracts_2
public import GitHub_Types
public import GitHub_Types_1

extension GitHub.Path.Orgs.Item.Codespaces.Secrets {
    public struct PublicKey: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
    }
}

extension GitHub.Path.Orgs.Item.Codespaces.Secrets {
    public var publicKey: GitHub.Path.Orgs.Item.Codespaces.Secrets.PublicKey { .init(contract: contract, org: org) }
}

extension GitHub.Path.Orgs.Item.Codespaces.Secrets.PublicKey {
    public func get() async throws(GitHub.Failure) -> GitHub.CodespacesPublicKey { try await self.contract.orgs.codespaces.secrets.publicKey.get(org: self.org) }
}
