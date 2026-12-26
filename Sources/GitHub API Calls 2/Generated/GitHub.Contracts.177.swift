public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
import GitHub_API_Contracts_5
public import GitHub_Types
public import GitHub_Types_2

extension GitHub.Path.Repos.Item.Community {
    public struct Profile: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
    }
}

extension GitHub.Path.Repos.Item.Community {
    public var profile: GitHub.Path.Repos.Item.Community.Profile { .init(contract: contract, owner: owner, repo: repo) }
}

extension GitHub.Path.Repos.Item.Community.Profile {
    public func get() async throws(GitHub.Failure) -> GitHub.CommunityProfile { try await self.contract.repos.community.profile.get(owner: self.owner, repo: self.repo) }
}
