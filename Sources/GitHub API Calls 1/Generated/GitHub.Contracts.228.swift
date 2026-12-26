public import GitHub
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_2
public import GitHub_Types

extension GitHub.Path.Orgs.Item.Dependabot {
    public struct Alerts: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
    }
}

extension GitHub.Path.Orgs.Item.Dependabot {
    public var alerts: GitHub.Path.Orgs.Item.Dependabot.Alerts { .init(contract: contract, org: org) }
}

extension GitHub.Path.Orgs.Item.Dependabot.Alerts {
    public func list(
        classification: Swift.String? = nil,
        state: Swift.String? = nil,
        severity: Swift.String? = nil,
        ecosystem: Swift.String? = nil,
        package: Swift.String? = nil,
        epssPercentage: Swift.String? = nil,
        artifactRegistryUrl: Swift.String? = nil,
        artifactRegistry: Swift.String? = nil,
        has: GitHubContracts2.Orgs.Dependabot.Alerts.Request.ListQuery.Has? = nil,
        assignee: Swift.String? = nil,
        runtimeRisk: Swift.String? = nil,
        scope: GitHubContracts2.Orgs.Dependabot.Alerts.Request.ListQuery.Scope? = nil,
        relationship: Swift.String? = nil,
        sort: GitHubContracts2.Orgs.Dependabot.Alerts.Request.ListQuery.Sort? = nil,
        direction: GitHubContracts2.Orgs.Dependabot.Alerts.Request.ListQuery.Direction? = nil,
        before: Swift.String? = nil,
        after: Swift.String? = nil,
        perPage: Int64? = nil
    ) async throws(GitHub.Failure) -> [GitHub.DependabotAlertWithRepository] {
        try await self.contract.orgs.dependabot.alerts.list(
            org: self.org,
            GitHubContracts2.Orgs.Dependabot.Alerts.Request.ListQuery(
                classification: classification,
                state: state,
                severity: severity,
                ecosystem: ecosystem,
                package: package,
                epssPercentage: epssPercentage,
                artifactRegistryUrl: artifactRegistryUrl,
                artifactRegistry: artifactRegistry,
                has: has,
                assignee: assignee,
                runtimeRisk: runtimeRisk,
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
