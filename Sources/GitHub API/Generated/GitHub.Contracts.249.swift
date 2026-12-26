public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_7
public import GitHub_Types
public import GitHub_Types_2

extension GitHub.Path {
    public struct Ghsa: Sendable {
        package let contract: GitHubContracts.API
        package let ghsaId: Swift.String
    }
}

extension GitHub.Path {
    public func ghsa(_ ghsaId: Swift.String) -> GitHub.Path.Ghsa { .init(contract: contract, ghsaId: ghsaId) }
}

extension GitHub.Path.Ghsa {
    public func get() async throws(GitHub.Failure) -> GitHub.GlobalAdvisory { try await self.contract.advisories.get(ghsaId: self.ghsaId) }
}
