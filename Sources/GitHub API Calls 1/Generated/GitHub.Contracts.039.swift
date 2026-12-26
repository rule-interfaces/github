public import GitHub
import GitHub_API_Contracts_9
public import GitHub_Types
public import GitHub_Types_1

extension GitHub.Path {
    public struct CodesOfConduct: Sendable {
        package let contract: GitHubContracts.API
    }
}

extension GitHub.Path {
    public var codesOfConduct: GitHub.Path.CodesOfConduct { .init(contract: contract) }
}

extension GitHub.Path.CodesOfConduct {
    public func list() async throws(GitHub.Failure) -> [GitHub.CodeOfConduct] { try await self.contract.codesOfConduct.list() }
}
