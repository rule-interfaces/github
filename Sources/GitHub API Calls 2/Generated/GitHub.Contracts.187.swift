public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_5
public import GitHub_Types

extension GitHub.Path.Repos.Item.Dependabot {
    public struct Alerts: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
    }
}

extension GitHub.Path.Repos.Item.Dependabot {
    public var alerts: GitHub.Path.Repos.Item.Dependabot.Alerts { .init(contract: contract, owner: owner, repo: repo) }
}

extension GitHub.Path.Repos.Item.Dependabot.Alerts {
    public func list(
        classification: Swift.String? = nil,
        state: Swift.String? = nil,
        severity: Swift.String? = nil,
        ecosystem: Swift.String? = nil,
        package: Swift.String? = nil,
        manifest: Swift.String? = nil,
        epssPercentage: Swift.String? = nil,
        has: GitHubContracts5.Repos.Dependabot.Alerts.Request.ListQuery.Has? = nil,
        assignee: Swift.String? = nil,
        scope: GitHubContracts5.Repos.Dependabot.Alerts.Request.ListQuery.Scope? = nil,
        relationship: Swift.String? = nil,
        sort: GitHubContracts5.Repos.Dependabot.Alerts.Request.ListQuery.Sort? = nil,
        direction: GitHubContracts5.Repos.Dependabot.Alerts.Request.ListQuery.Direction? = nil,
        before: Swift.String? = nil,
        after: Swift.String? = nil,
        perPage: Int64? = nil
    ) async throws(GitHub.Failure) -> [GitHub.DependabotAlert] {
        try await self.contract.repos.dependabot.alerts.list(
            owner: self.owner,
            repo: self.repo,
            GitHubContracts5.Repos.Dependabot.Alerts.Request.ListQuery(
                classification: classification,
                state: state,
                severity: severity,
                ecosystem: ecosystem,
                package: package,
                manifest: manifest,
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
