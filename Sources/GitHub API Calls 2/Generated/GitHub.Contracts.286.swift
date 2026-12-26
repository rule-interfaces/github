public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_7
public import GitHub_Types
public import GitHub_Types_2
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path.Repos.Item.SecretScanning {
    public struct CustomPatterns: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
    }
}

extension GitHub.Path.Repos.Item.SecretScanning {
    public var customPatterns: GitHub.Path.Repos.Item.SecretScanning.CustomPatterns { .init(contract: contract, owner: owner, repo: repo) }
}

extension GitHub.Path.Repos.Item.SecretScanning.CustomPatterns {
    public func list(
        state: GitHubContracts7.Repos.SecretScanning.CustomPatterns.Request.ListQuery.State? = nil,
        pushProtection: GitHubContracts7.Repos.SecretScanning.CustomPatterns.Request.ListQuery.PushProtection? = nil,
        dryRunStatus: GitHubContracts7.Repos.SecretScanning.CustomPatterns.Request.ListQuery.DryRunStatus? = nil,
        sort: GitHubContracts7.Repos.SecretScanning.CustomPatterns.Request.ListQuery.Sort? = nil,
        direction: GitHubContracts7.Repos.SecretScanning.CustomPatterns.Request.ListQuery.Direction? = nil,
        before: Swift.String? = nil,
        after: Swift.String? = nil
    ) async throws(GitHub.Failure) -> [GitHub.SecretScanningCustomPatternWithDryRun] {
        try await self.contract.repos.secretScanning.customPatterns.list(
            owner: self.owner,
            repo: self.repo,
            GitHubContracts7.Repos.SecretScanning.CustomPatterns.Request.ListQuery(
                state: state,
                pushProtection: pushProtection,
                dryRunStatus: dryRunStatus,
                sort: sort,
                direction: direction,
                before: before,
                after: after
            )
        ).body
    }

    public func create(patterns: [GitHub.SecretScanningCustomPatternToCreate]) async throws(GitHub.Failure) -> GitHubContracts7.Repos.SecretScanning.CustomPatterns.Reply.Create {
        try await self.contract.repos.secretScanning.customPatterns.create(owner: self.owner, repo: self.repo, GitHubContracts7.Repos.SecretScanning.CustomPatterns.Request.Create(patterns: patterns))
    }

    public func delete(
        patterns: [GitHub.SecretScanningCustomPatternToDelete],
        postDeleteAction: GitHubContracts7.Repos.SecretScanning.CustomPatterns.Request.Delete.PostDeleteAction? = nil
    ) async throws(GitHub.Failure) {
        try await self.contract.repos.secretScanning.customPatterns.delete(
            owner: self.owner,
            repo: self.repo,
            GitHubContracts7.Repos.SecretScanning.CustomPatterns.Request.Delete(patterns: patterns, postDeleteAction: postDeleteAction)
        )
    }

    public func listReply(
        state: GitHubContracts7.Repos.SecretScanning.CustomPatterns.Request.ListQuery.State? = nil,
        pushProtection: GitHubContracts7.Repos.SecretScanning.CustomPatterns.Request.ListQuery.PushProtection? = nil,
        dryRunStatus: GitHubContracts7.Repos.SecretScanning.CustomPatterns.Request.ListQuery.DryRunStatus? = nil,
        sort: GitHubContracts7.Repos.SecretScanning.CustomPatterns.Request.ListQuery.Sort? = nil,
        direction: GitHubContracts7.Repos.SecretScanning.CustomPatterns.Request.ListQuery.Direction? = nil,
        before: Swift.String? = nil,
        after: Swift.String? = nil
    ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts7.Repos.SecretScanning.CustomPatterns.Reply.ListHeaders, [GitHub.SecretScanningCustomPatternWithDryRun]> {
        try await self.contract.repos.secretScanning.customPatterns.list(
            owner: self.owner,
            repo: self.repo,
            GitHubContracts7.Repos.SecretScanning.CustomPatterns.Request.ListQuery(
                state: state,
                pushProtection: pushProtection,
                dryRunStatus: dryRunStatus,
                sort: sort,
                direction: direction,
                before: before,
                after: after
            )
        )
    }
}
