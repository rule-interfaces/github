public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_5
public import GitHub_Types

extension GitHub.Path.Repos.Item.CodeScanning {
    public struct Alerts: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
    }
}

extension GitHub.Path.Repos.Item.CodeScanning {
    public var alerts: GitHub.Path.Repos.Item.CodeScanning.Alerts { .init(contract: contract, owner: owner, repo: repo) }
}

extension GitHub.Path.Repos.Item.CodeScanning.Alerts {
    public func list(
        toolName: Swift.String? = nil,
        toolGuid: Swift.String? = nil,
        page: Int64? = nil,
        perPage: Int64? = nil,
        ref: Swift.String? = nil,
        pr: Int64? = nil,
        direction: GitHubContracts5.Repos.CodeScanning.Alerts.Request.ListQuery.Direction? = nil,
        before: Swift.String? = nil,
        after: Swift.String? = nil,
        sort: GitHubContracts5.Repos.CodeScanning.Alerts.Request.ListQuery.Sort? = nil,
        state: GitHubContracts5.Repos.CodeScanning.Alerts.Request.ListQuery.State? = nil,
        severity: GitHubContracts5.Repos.CodeScanning.Alerts.Request.ListQuery.Severity? = nil,
        assignees: Swift.String? = nil
    ) async throws(GitHub.Failure) -> [GitHub.CodeScanningAlertItems] {
        try await self.contract.repos.codeScanning.alerts.list(
            owner: self.owner,
            repo: self.repo,
            GitHubContracts5.Repos.CodeScanning.Alerts.Request.ListQuery(
                toolName: toolName,
                toolGuid: toolGuid,
                page: page,
                perPage: perPage,
                ref: ref,
                pr: pr,
                direction: direction,
                before: before,
                after: after,
                sort: sort,
                state: state,
                severity: severity,
                assignees: assignees
            )
        )
    }
}
