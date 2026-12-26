public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
import GitHub_API_Contracts_5
public import GitHub_Types
public import GitHub_Types_1
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path.Repos.Item.Dependabot {
    public struct Updates: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
    }
}

extension GitHub.Path.Repos.Item.Dependabot {
    public var updates: GitHub.Path.Repos.Item.Dependabot.Updates { .init(contract: contract, owner: owner, repo: repo) }
}

extension GitHub.Path.Repos.Item.Dependabot.Updates {
    public func create(packageEcosystem: Swift.String, directory: Swift.String, targetBranch: Swift.String? = nil) async throws(GitHub.Failure) -> GitHub.DependabotUpdateJob {
        try await self.contract.repos.dependabot.updates.create(
            owner: self.owner,
            repo: self.repo,
            GitHubContracts5.Repos.Dependabot.Updates.Request.Create(packageEcosystem: packageEcosystem, directory: directory, targetBranch: targetBranch)
        ).body
    }

    public func createReply(
        packageEcosystem: Swift.String,
        directory: Swift.String,
        targetBranch: Swift.String? = nil
    ) async throws(GitHub.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, GitHub.DependabotUpdateJob> {
        try await self.contract.repos.dependabot.updates.create(
            owner: self.owner,
            repo: self.repo,
            GitHubContracts5.Repos.Dependabot.Updates.Request.Create(packageEcosystem: packageEcosystem, directory: directory, targetBranch: targetBranch)
        )
    }
}
