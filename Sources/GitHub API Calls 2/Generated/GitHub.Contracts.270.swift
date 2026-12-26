public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
import GitHub_API_Contracts_7
public import GitHub_Types
public import GitHub_Types_1

extension GitHub.Path.Repos.Item {
    public struct Readme: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
    }
}

extension GitHub.Path.Repos.Item {
    public var readme: GitHub.Path.Repos.Item.Readme { .init(contract: contract, owner: owner, repo: repo) }
}

extension GitHub.Path.Repos.Item.Readme {
    public func get(ref: Swift.String? = nil) async throws(GitHub.Failure) -> GitHub.ContentFile {
        try await self.contract.repos.readme.get(owner: self.owner, repo: self.repo, GitHubContracts7.Repos.Readme.Request.GetOwnerRepoQuery(ref: ref))
    }
}
