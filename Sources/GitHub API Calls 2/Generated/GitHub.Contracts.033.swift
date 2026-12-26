public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
import GitHub_API_Contracts_3
public import GitHub_Types
public import GitHub_Types_2

extension GitHub.Path.Orgs.Item.Ruleset {
    public struct History: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
        package let rulesetId: Int64
    }
}

extension GitHub.Path.Orgs.Item.Ruleset {
    public var history: GitHub.Path.Orgs.Item.Ruleset.History { .init(contract: contract, org: org, rulesetId: rulesetId) }
}

extension GitHub.Path.Orgs.Item.Ruleset.History {
    public func list(perPage: Int64? = nil, page: Int64? = nil) async throws(GitHub.Failure) -> [GitHub.RulesetVersion] {
        try await self.contract.orgs.rulesets.history.list(org: self.org, rulesetId: self.rulesetId, GitHubContracts3.Orgs.Rulesets.History.Request.ListQuery(perPage: perPage, page: page))
    }
}
