public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_10
public import GitHub_Types

extension GitHub.Path.User {
    public struct StarredStep: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
    }
}

extension GitHub.Path.User {
    public func starred(_ owner: Swift.String, _ repo: Swift.String) -> GitHub.Path.User.StarredStep { .init(contract: contract, owner: owner, repo: repo) }
}

extension GitHub.Path.User.StarredStep {
    public func get() async throws(GitHub.Failure) { try await self.contract.user.starred.get(owner: self.owner, repo: self.repo) }

    public func replace() async throws(GitHub.Failure) { try await self.contract.user.starred.replace(owner: self.owner, repo: self.repo) }

    public func delete() async throws(GitHub.Failure) { try await self.contract.user.starred.delete(owner: self.owner, repo: self.repo) }
}
