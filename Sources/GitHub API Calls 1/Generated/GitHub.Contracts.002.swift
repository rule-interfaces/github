public import GitHub
public import GitHub_Types
public import GitHub_Types_2

extension GitHub {
    public struct Path: Sendable {
        package let contract: GitHubContracts.API

        public init(_ api: GitHubContracts.API) { contract = api }
    }
}

extension GitHub.Path {
    public func get() async throws(GitHub.Failure) -> GitHub.Root { try await self.contract.get() }
}
