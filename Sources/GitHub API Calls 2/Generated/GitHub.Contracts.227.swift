public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_6
public import GitHub_Types
public import GitHub_Types_1
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path.Repos.Item {
    public struct Import: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
    }
}

extension GitHub.Path.Repos.Item {
    public var `import`: GitHub.Path.Repos.Item.Import { .init(contract: contract, owner: owner, repo: repo) }
}

extension GitHub.Path.Repos.Item.Import {
    public func get() async throws(GitHub.Failure) -> GitHub.Import { try await self.contract.repos.`import`.get(owner: self.owner, repo: self.repo) }

    public func replace(
        vcsUrl: Swift.String,
        vcs: GitHubContracts6.Repos.Import.Request.Replace.Vcs? = nil,
        vcsUsername: Swift.String? = nil,
        vcsPassword: Swift.String? = nil,
        tfvcProject: Swift.String? = nil
    ) async throws(GitHub.Failure) -> GitHub.Import {
        try await self.contract.repos.`import`.replace(
            owner: self.owner,
            repo: self.repo,
            GitHubContracts6.Repos.Import.Request.Replace(vcsUrl: vcsUrl, vcs: vcs, vcsUsername: vcsUsername, vcsPassword: vcsPassword, tfvcProject: tfvcProject)
        ).body
    }

    public func update(
        vcsUsername: Swift.String? = nil,
        vcsPassword: Swift.String? = nil,
        vcs: GitHubContracts6.Repos.Import.Request.Update.Vcs? = nil,
        tfvcProject: Swift.String? = nil
    ) async throws(GitHub.Failure) -> GitHub.Import {
        try await self.contract.repos.`import`.update(
            owner: self.owner,
            repo: self.repo,
            GitHubContracts6.Repos.Import.Request.Update(vcsUsername: vcsUsername, vcsPassword: vcsPassword, vcs: vcs, tfvcProject: tfvcProject)
        )
    }

    public func delete() async throws(GitHub.Failure) { try await self.contract.repos.`import`.delete(owner: self.owner, repo: self.repo) }

    public func replaceReply(
        vcsUrl: Swift.String,
        vcs: GitHubContracts6.Repos.Import.Request.Replace.Vcs? = nil,
        vcsUsername: Swift.String? = nil,
        vcsPassword: Swift.String? = nil,
        tfvcProject: Swift.String? = nil
    ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts6.Repos.Import.Reply.ReplaceHeaders, GitHub.Import> {
        try await self.contract.repos.`import`.replace(
            owner: self.owner,
            repo: self.repo,
            GitHubContracts6.Repos.Import.Request.Replace(vcsUrl: vcsUrl, vcs: vcs, vcsUsername: vcsUsername, vcsPassword: vcsPassword, tfvcProject: tfvcProject)
        )
    }
}
