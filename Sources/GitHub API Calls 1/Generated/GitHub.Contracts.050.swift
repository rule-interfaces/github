public import GitHub
import GitHub_API_Contracts_9
public import GitHub_Types
public import GitHub_Types_1

extension GitHub.Path.Gitignore.Templates {
    public struct Item: Sendable {
        package let contract: GitHubContracts.API
        package let name: Swift.String
    }
}

extension GitHub.Path.Gitignore.Templates {
    public func callAsFunction(_ name: Swift.String) -> GitHub.Path.Gitignore.Templates.Item { .init(contract: contract, name: name) }
}

extension GitHub.Path.Gitignore.Templates.Item {
    public func get() async throws(GitHub.Failure) -> GitHub.GitignoreTemplate { try await self.contract.gitignore.templates.get(name: self.name) }
}
