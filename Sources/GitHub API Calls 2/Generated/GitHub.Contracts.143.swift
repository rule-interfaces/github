public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
import GitHub_API_Contracts_5
public import GitHub_Types
public import GitHub_Types_2

extension GitHub.Path.Repos.Item.CodeScanning.Codeql {
    public struct Language: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
        package let language: Swift.String
    }
}

extension GitHub.Path.Repos.Item.CodeScanning.Codeql {
    public func language(_ language: Swift.String) -> GitHub.Path.Repos.Item.CodeScanning.Codeql.Language { .init(contract: contract, owner: owner, repo: repo, language: language) }
}

extension GitHub.Path.Repos.Item.CodeScanning.Codeql.Language {
    public func get() async throws(GitHub.Failure) -> GitHub.CodeScanningCodeqlDatabase {
        try await self.contract.repos.codeScanning.codeql.databases.get(owner: self.owner, repo: self.repo, language: self.language)
    }

    public func delete() async throws(GitHub.Failure) { try await self.contract.repos.codeScanning.codeql.databases.delete(owner: self.owner, repo: self.repo, language: self.language) }
}
