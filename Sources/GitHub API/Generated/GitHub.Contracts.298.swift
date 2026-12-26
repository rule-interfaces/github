public import GitHub
public import GitHub_API_Calls_1
public import GitHub_API_Contracts_9
public import GitHub_Types

extension GitHub.Path {
    public struct Gist: Sendable {
        package let contract: GitHubContracts.API
        package let gistId: Swift.String
    }
}

extension GitHub.Path {
    public func gist(_ gistId: Swift.String) -> GitHub.Path.Gist { .init(contract: contract, gistId: gistId) }
}

extension GitHub.Path.Gist {
    public func get() async throws(GitHub.Failure) -> GitHub.GistSimple { try await self.contract.gists.get(gistId: self.gistId) }

    public func update(description: Swift.String? = nil, files: [Swift.String: GitHubContracts9.Gists.Request.Update.Files]? = nil) async throws(GitHub.Failure) -> GitHub.GistSimple {
        try await self.contract.gists.update(gistId: self.gistId, GitHubContracts9.Gists.Request.Update(description: description, files: files))
    }

    public func delete() async throws(GitHub.Failure) { try await self.contract.gists.delete(gistId: self.gistId) }
}
