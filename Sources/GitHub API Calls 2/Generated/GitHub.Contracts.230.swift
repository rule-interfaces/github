public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_6
public import GitHub_Types
public import GitHub_Types_1

extension GitHub.Path.Repos.Item.Import {
    public struct Lfs: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
    }
}

extension GitHub.Path.Repos.Item.Import {
    public var lfs: GitHub.Path.Repos.Item.Import.Lfs { .init(contract: contract, owner: owner, repo: repo) }
}

extension GitHub.Path.Repos.Item.Import.Lfs {
    public func update(useLfs: GitHubContracts6.Repos.Import.Lfs.Request.Update.UseLfs) async throws(GitHub.Failure) -> GitHub.Import {
        try await self.contract.repos.`import`.lfs.update(owner: self.owner, repo: self.repo, GitHubContracts6.Repos.Import.Lfs.Request.Update(useLfs: useLfs))
    }
}
