public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
import GitHub_API_Contracts_5
public import GitHub_Types
public import GitHub_Types_1

extension GitHub.Path.Repos.Item.Dependabot.Secrets {
    public struct PublicKey: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
    }
}

extension GitHub.Path.Repos.Item.Dependabot.Secrets {
    public var publicKey: GitHub.Path.Repos.Item.Dependabot.Secrets.PublicKey { .init(contract: contract, owner: owner, repo: repo) }
}

extension GitHub.Path.Repos.Item.Dependabot.Secrets.PublicKey {
    public func get() async throws(GitHub.Failure) -> GitHub.DependabotPublicKey { try await self.contract.repos.dependabot.secrets.publicKey.get(owner: self.owner, repo: self.repo) }
}
