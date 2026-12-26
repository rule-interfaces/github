public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
import GitHub_API_Contracts_5
public import GitHub_Types
public import GitHub_Types_2

extension GitHub.Path.Repos.Item.CodeScanning.Codeql {
    public struct Databases: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
    }
}

extension GitHub.Path.Repos.Item.CodeScanning.Codeql {
    public var databases: GitHub.Path.Repos.Item.CodeScanning.Codeql.Databases { .init(contract: contract, owner: owner, repo: repo) }
}

extension GitHub.Path.Repos.Item.CodeScanning.Codeql.Databases {
    public func list() async throws(GitHub.Failure) -> [GitHub.CodeScanningCodeqlDatabase] { try await self.contract.repos.codeScanning.codeql.databases.list(owner: self.owner, repo: self.repo) }
}
