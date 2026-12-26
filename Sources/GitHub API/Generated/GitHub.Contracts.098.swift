public import GitHub
public import GitHub_API_Calls_1
public import GitHub_API_Calls_2
import GitHub_API_Contracts_12
import GitHub_API_Contracts_7
public import GitHub_Types
public import GitHub_Types_1

extension GitHub.Path.Repos.Item {
    public struct Dir: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
        package let dir: Swift.String
    }
}

extension GitHub.Path.Repos.Item {
    public func dir(_ dir: Swift.String) -> GitHub.Path.Repos.Item.Dir { .init(contract: contract, owner: owner, repo: repo, dir: dir) }
}

extension GitHub.Path.Repos.Item.Dir {
    public func get(ref: Swift.String? = nil) async throws(GitHub.Failure) -> GitHub.ContentFile {
        try await self.contract.repos.readme.get(owner: self.owner, repo: self.repo, dir: self.dir, GitHubContracts7.Repos.Readme.Request.GetOwnerRepoDirQuery(ref: ref))
    }
}
