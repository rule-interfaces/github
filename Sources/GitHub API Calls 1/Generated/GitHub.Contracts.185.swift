public import GitHub
public import GitHub_API_Contracts_1
import GitHub_API_Contracts_12
public import GitHub_Types
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path.Orgs.Item.CodeScanning {
    public struct Alerts: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
    }
}

extension GitHub.Path.Orgs.Item.CodeScanning {
    public var alerts: GitHub.Path.Orgs.Item.CodeScanning.Alerts { .init(contract: contract, org: org) }
}

extension GitHub.Path.Orgs.Item.CodeScanning.Alerts {
    public func list(
        toolName: Swift.String? = nil,
        toolGuid: Swift.String? = nil,
        before: Swift.String? = nil,
        after: Swift.String? = nil,
        page: Int64? = nil,
        perPage: Int64? = nil,
        direction: GitHubContracts1.Orgs.CodeScanning.Alerts.Request.ListQuery.Direction? = nil,
        state: GitHubContracts1.Orgs.CodeScanning.Alerts.Request.ListQuery.State? = nil,
        sort: GitHubContracts1.Orgs.CodeScanning.Alerts.Request.ListQuery.Sort? = nil,
        severity: GitHubContracts1.Orgs.CodeScanning.Alerts.Request.ListQuery.Severity? = nil,
        assignees: Swift.String? = nil
    ) async throws(GitHub.Failure) -> [GitHub.CodeScanningOrganizationAlertItems] {
        try await self.contract.orgs.codeScanning.alerts.list(
            org: self.org,
            GitHubContracts1.Orgs.CodeScanning.Alerts.Request.ListQuery(
                toolName: toolName,
                toolGuid: toolGuid,
                before: before,
                after: after,
                page: page,
                perPage: perPage,
                direction: direction,
                state: state,
                sort: sort,
                severity: severity,
                assignees: assignees
            )
        ).body
    }

    public func listReply(
        toolName: Swift.String? = nil,
        toolGuid: Swift.String? = nil,
        before: Swift.String? = nil,
        after: Swift.String? = nil,
        page: Int64? = nil,
        perPage: Int64? = nil,
        direction: GitHubContracts1.Orgs.CodeScanning.Alerts.Request.ListQuery.Direction? = nil,
        state: GitHubContracts1.Orgs.CodeScanning.Alerts.Request.ListQuery.State? = nil,
        sort: GitHubContracts1.Orgs.CodeScanning.Alerts.Request.ListQuery.Sort? = nil,
        severity: GitHubContracts1.Orgs.CodeScanning.Alerts.Request.ListQuery.Severity? = nil,
        assignees: Swift.String? = nil
    ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts1.Orgs.CodeScanning.Alerts.Reply.ListHeaders, [GitHub.CodeScanningOrganizationAlertItems]> {
        try await self.contract.orgs.codeScanning.alerts.list(
            org: self.org,
            GitHubContracts1.Orgs.CodeScanning.Alerts.Request.ListQuery(
                toolName: toolName,
                toolGuid: toolGuid,
                before: before,
                after: after,
                page: page,
                perPage: perPage,
                direction: direction,
                state: state,
                sort: sort,
                severity: severity,
                assignees: assignees
            )
        )
    }
}
