public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_10
public import GitHub_Types
public import JSON

extension GitHub.Path.User {
    public struct Codespace: Sendable {
        package let contract: GitHubContracts.API
        package let codespaceName: Swift.String
    }
}

extension GitHub.Path.User {
    public func codespace(_ codespaceName: Swift.String) -> GitHub.Path.User.Codespace { .init(contract: contract, codespaceName: codespaceName) }
}

extension GitHub.Path.User.Codespace {
    public func get() async throws(GitHub.Failure) -> GitHub.Codespace { try await self.contract.user.codespaces.get(codespaceName: self.codespaceName) }

    public func update(machine: Swift.String? = nil, displayName: Swift.String? = nil, recentFolders: [Swift.String]? = nil) async throws(GitHub.Failure) -> GitHub.Codespace {
        try await self.contract.user.codespaces.update(
            codespaceName: self.codespaceName,
            GitHubContracts10.User.Codespaces.Request.Update(machine: machine, displayName: displayName, recentFolders: recentFolders)
        )
    }

    public func delete() async throws(GitHub.Failure) -> JSON { try await self.contract.user.codespaces.delete(codespaceName: self.codespaceName) }

    public func publish(name: Swift.String? = nil, private: Bool? = nil) async throws(GitHub.Failure) -> GitHub.CodespaceWithFullRepository {
        try await self.contract.user.codespaces.publish(codespaceName: self.codespaceName, GitHubContracts10.User.Codespaces.Request.Publish(name: name, private: `private`))
    }

    public func start() async throws(GitHub.Failure) -> GitHub.Codespace { try await self.contract.user.codespaces.start(codespaceName: self.codespaceName) }

    public func stop() async throws(GitHub.Failure) -> GitHub.Codespace { try await self.contract.user.codespaces.stop(codespaceName: self.codespaceName) }
}
