public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
import GitHub_API_Contracts_5
public import GitHub_Types
public import GitHub_Types_1

extension GitHub.Path.Repos.Item.Codeowners {
    public struct Errors: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
    }
}

extension GitHub.Path.Repos.Item.Codeowners {
    public var errors: GitHub.Path.Repos.Item.Codeowners.Errors { .init(contract: contract, owner: owner, repo: repo) }
}

extension GitHub.Path.Repos.Item.Codeowners.Errors {
    public func get(ref: Swift.String? = nil) async throws(GitHub.Failure) -> GitHub.CodeownersErrors {
        try await self.contract.repos.codeowners.errors.get(owner: self.owner, repo: self.repo, GitHubContracts5.Repos.Codeowners.Errors.Request.GetQuery(ref: ref))
    }
}
