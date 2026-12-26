public import GitHub
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_3
public import GitHub_Types
public import GitHub_Types_2
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path.Orgs.Item.SecretScanning {
    public struct CustomPatterns: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
    }
}

extension GitHub.Path.Orgs.Item.SecretScanning {
    public var customPatterns: GitHub.Path.Orgs.Item.SecretScanning.CustomPatterns { .init(contract: contract, org: org) }
}

extension GitHub.Path.Orgs.Item.SecretScanning.CustomPatterns {
    public func list(
        state: GitHubContracts3.Orgs.SecretScanning.CustomPatterns.Request.ListQuery.State? = nil,
        pushProtection: GitHubContracts3.Orgs.SecretScanning.CustomPatterns.Request.ListQuery.PushProtection? = nil,
        dryRunStatus: GitHubContracts3.Orgs.SecretScanning.CustomPatterns.Request.ListQuery.DryRunStatus? = nil,
        sort: GitHubContracts3.Orgs.SecretScanning.CustomPatterns.Request.ListQuery.Sort? = nil,
        direction: GitHubContracts3.Orgs.SecretScanning.CustomPatterns.Request.ListQuery.Direction? = nil,
        before: Swift.String? = nil,
        after: Swift.String? = nil
    ) async throws(GitHub.Failure) -> [GitHub.SecretScanningCustomPatternWithDryRun] {
        try await self.contract.orgs.secretScanning.customPatterns.list(
            org: self.org,
            GitHubContracts3.Orgs.SecretScanning.CustomPatterns.Request.ListQuery(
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

    public func create(patterns: [GitHub.SecretScanningCustomPatternToCreate]) async throws(GitHub.Failure) -> GitHubContracts3.Orgs.SecretScanning.CustomPatterns.Reply.Create {
        try await self.contract.orgs.secretScanning.customPatterns.create(org: self.org, GitHubContracts3.Orgs.SecretScanning.CustomPatterns.Request.Create(patterns: patterns))
    }

    public func delete(
        patterns: [GitHub.SecretScanningCustomPatternToDelete],
        postDeleteAction: GitHubContracts3.Orgs.SecretScanning.CustomPatterns.Request.Delete.PostDeleteAction? = nil
    ) async throws(GitHub.Failure) {
        try await self.contract.orgs.secretScanning.customPatterns.delete(
            org: self.org,
            GitHubContracts3.Orgs.SecretScanning.CustomPatterns.Request.Delete(patterns: patterns, postDeleteAction: postDeleteAction)
        )
    }

    public func listReply(
        state: GitHubContracts3.Orgs.SecretScanning.CustomPatterns.Request.ListQuery.State? = nil,
        pushProtection: GitHubContracts3.Orgs.SecretScanning.CustomPatterns.Request.ListQuery.PushProtection? = nil,
        dryRunStatus: GitHubContracts3.Orgs.SecretScanning.CustomPatterns.Request.ListQuery.DryRunStatus? = nil,
        sort: GitHubContracts3.Orgs.SecretScanning.CustomPatterns.Request.ListQuery.Sort? = nil,
        direction: GitHubContracts3.Orgs.SecretScanning.CustomPatterns.Request.ListQuery.Direction? = nil,
        before: Swift.String? = nil,
        after: Swift.String? = nil
    ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts3.Orgs.SecretScanning.CustomPatterns.Reply.ListHeaders, [GitHub.SecretScanningCustomPatternWithDryRun]> {
        try await self.contract.orgs.secretScanning.customPatterns.list(
            org: self.org,
            GitHubContracts3.Orgs.SecretScanning.CustomPatterns.Request.ListQuery(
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
