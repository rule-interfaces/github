public import GitHub
public import GitHub_API_Calls_1
public import GitHub_API_Contracts_9
public import GitHub_Types

extension GitHub.Path.Enterprise.Dependabot {
    public struct Alerts: Sendable {
        package let contract: GitHubContracts.API
        package let enterprise: Swift.String
    }
}

extension GitHub.Path.Enterprise.Dependabot {
    public var alerts: GitHub.Path.Enterprise.Dependabot.Alerts { .init(contract: contract, enterprise: enterprise) }
}

extension GitHub.Path.Enterprise.Dependabot.Alerts {
    public func list(
        classification: Swift.String? = nil,
        state: Swift.String? = nil,
        severity: Swift.String? = nil,
        ecosystem: Swift.String? = nil,
        package: Swift.String? = nil,
        epssPercentage: Swift.String? = nil,
        has: GitHubContracts9.Enterprises.Dependabot.Alerts.Request.ListQuery.Has? = nil,
        assignee: Swift.String? = nil,
        scope: GitHubContracts9.Enterprises.Dependabot.Alerts.Request.ListQuery.Scope? = nil,
        relationship: Swift.String? = nil,
        sort: GitHubContracts9.Enterprises.Dependabot.Alerts.Request.ListQuery.Sort? = nil,
        direction: GitHubContracts9.Enterprises.Dependabot.Alerts.Request.ListQuery.Direction? = nil,
        before: Swift.String? = nil,
        after: Swift.String? = nil,
        perPage: Int64? = nil
    ) async throws(GitHub.Failure) -> [GitHub.DependabotAlertWithRepository] {
        try await self.contract.enterprises.dependabot.alerts.list(
            enterprise: self.enterprise,
            GitHubContracts9.Enterprises.Dependabot.Alerts.Request.ListQuery(
                classification: classification,
                state: state,
                severity: severity,
                ecosystem: ecosystem,
                package: package,
                epssPercentage: epssPercentage,
                has: has,
                assignee: assignee,
                scope: scope,
                relationship: relationship,
                sort: sort,
                direction: direction,
                before: before,
                after: after,
                perPage: perPage
            )
        )
    }
}
