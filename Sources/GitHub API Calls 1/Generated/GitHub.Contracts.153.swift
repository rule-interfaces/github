public import GitHub
import GitHub_API_Contracts_1
import GitHub_API_Contracts_12
public import GitHub_Types
public import GitHub_Types_1

extension GitHub.Path.Orgs.Item.Agents.Secrets {
    public struct PublicKey: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
    }
}

extension GitHub.Path.Orgs.Item.Agents.Secrets {
    public var publicKey: GitHub.Path.Orgs.Item.Agents.Secrets.PublicKey { .init(contract: contract, org: org) }
}

extension GitHub.Path.Orgs.Item.Agents.Secrets.PublicKey {
    public func get() async throws(GitHub.Failure) -> GitHub.ActionsPublicKey { try await self.contract.orgs.agents.secrets.publicKey.get(org: self.org) }
}
