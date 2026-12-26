public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_7
public import GitHub_Types
public import GitHub_Types_1

extension GitHub.Path.Repos.Item {
    public struct Rulesets: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
    }
}

extension GitHub.Path.Repos.Item {
    public var rulesets: GitHub.Path.Repos.Item.Rulesets { .init(contract: contract, owner: owner, repo: repo) }
}

extension GitHub.Path.Repos.Item.Rulesets {
    public func list(perPage: Int64? = nil, page: Int64? = nil, includesParents: Bool? = nil, targets: Swift.String? = nil) async throws(GitHub.Failure) -> [GitHub.RepositoryRuleset] {
        try await self.contract.repos.rulesets.list(
            owner: self.owner,
            repo: self.repo,
            GitHubContracts7.Repos.Rulesets.Request.ListQuery(perPage: perPage, page: page, includesParents: includesParents, targets: targets)
        )
    }

    public func create(
        name: Swift.String,
        enforcement: GitHubContracts7.Repos.Rulesets.Request.Create.Enforcement,
        target: GitHubContracts7.Repos.Rulesets.Request.Create.Target? = nil,
        bypassActors: [GitHub.RepositoryRulesetBypassActor]? = nil,
        conditions: GitHub.RepositoryRulesetConditions? = nil,
        rules: [GitHub.RepositoryRule]? = nil
    ) async throws(GitHub.Failure) -> GitHub.RepositoryRuleset {
        try await self.contract.repos.rulesets.create(
            owner: self.owner,
            repo: self.repo,
            GitHubContracts7.Repos.Rulesets.Request.Create(name: name, enforcement: enforcement, target: target, bypassActors: bypassActors, conditions: conditions, rules: rules)
        )
    }
}
