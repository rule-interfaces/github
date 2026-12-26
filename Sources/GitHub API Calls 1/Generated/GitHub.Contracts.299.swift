public import GitHub
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_3
public import GitHub_Types
public import GitHub_Types_1
public import GitHub_Types_2

extension GitHub.Path.Orgs.Item {
    public struct Rulesets: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
    }
}

extension GitHub.Path.Orgs.Item {
    public var rulesets: GitHub.Path.Orgs.Item.Rulesets { .init(contract: contract, org: org) }
}

extension GitHub.Path.Orgs.Item.Rulesets {
    public func list(perPage: Int64? = nil, page: Int64? = nil, targets: Swift.String? = nil) async throws(GitHub.Failure) -> [GitHub.RepositoryRuleset] {
        try await self.contract.orgs.rulesets.list(org: self.org, GitHubContracts3.Orgs.Rulesets.Request.ListQuery(perPage: perPage, page: page, targets: targets))
    }

    public func create(
        name: Swift.String,
        enforcement: GitHubContracts3.Orgs.Rulesets.Request.Create.Enforcement,
        target: GitHubContracts3.Orgs.Rulesets.Request.Create.Target? = nil,
        bypassActors: [GitHub.RepositoryRulesetBypassActor]? = nil,
        conditions: GitHub.OrgRulesetConditions? = nil,
        rules: [GitHub.OrgRules]? = nil
    ) async throws(GitHub.Failure) -> GitHub.RepositoryRuleset {
        try await self.contract.orgs.rulesets.create(
            org: self.org,
            GitHubContracts3.Orgs.Rulesets.Request.Create(name: name, enforcement: enforcement, target: target, bypassActors: bypassActors, conditions: conditions, rules: rules)
        )
    }
}
