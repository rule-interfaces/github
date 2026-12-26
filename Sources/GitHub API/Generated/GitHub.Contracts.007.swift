public import GitHub
public import GitHub_API_Calls_1
public import GitHub_API_Calls_2
import GitHub_API_Contracts_12
import GitHub_API_Contracts_4
public import GitHub_Types
public import GitHub_Types_1

extension GitHub.Path.Repos.Item {
    public struct Autolink: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
        package let autolinkId: Int64
    }
}

extension GitHub.Path.Repos.Item {
    public func autolink(_ autolinkId: Int64) -> GitHub.Path.Repos.Item.Autolink { .init(contract: contract, owner: owner, repo: repo, autolinkId: autolinkId) }
}

extension GitHub.Path.Repos.Item.Autolink {
    public func get() async throws(GitHub.Failure) -> GitHub.Autolink { try await self.contract.repos.autolinks.get(owner: self.owner, repo: self.repo, autolinkId: self.autolinkId) }

    public func delete() async throws(GitHub.Failure) { try await self.contract.repos.autolinks.delete(owner: self.owner, repo: self.repo, autolinkId: self.autolinkId) }
}
