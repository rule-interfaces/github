public import GitHub
import GitHub_API_Contracts_9
public import GitHub_Types

extension GitHub.Path {
    public struct Gitignore: Sendable {
        package let contract: GitHubContracts.API
    }
}

extension GitHub.Path {
    public var gitignore: GitHub.Path.Gitignore { .init(contract: contract) }
}

extension GitHub.Path.Gitignore {
    public struct Templates: Sendable {
        package let contract: GitHubContracts.API
    }
}

extension GitHub.Path.Gitignore {
    public var templates: GitHub.Path.Gitignore.Templates { .init(contract: contract) }
}

extension GitHub.Path.Gitignore.Templates {
    public func list() async throws(GitHub.Failure) -> [Swift.String] { try await self.contract.gitignore.templates.list() }
}
