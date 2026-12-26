public import GitHub
public import GitHub_API_Contracts_1
import GitHub_API_Contracts_12
public import GitHub_Types
public import GitHub_Types_2

extension GitHub.Path.Orgs.Item.Actions {
    public struct Policies: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
    }
}

extension GitHub.Path.Orgs.Item.Actions {
    public var policies: GitHub.Path.Orgs.Item.Actions.Policies { .init(contract: contract, org: org) }
}

extension GitHub.Path.Orgs.Item.Actions.Policies {
    public func list(perPage: Int64? = nil, page: Int64? = nil, hasParents: Bool? = nil) async throws(GitHub.Failure) -> GitHubContracts1.Orgs.Actions.Policies.Reply.List {
        try await self.contract.orgs.actions.policies.list(org: self.org, GitHubContracts1.Orgs.Actions.Policies.Request.ListQuery(perPage: perPage, page: page, hasParents: hasParents))
    }

    public func create(
        name: Swift.String,
        enforcement: GitHubContracts1.Orgs.Actions.Policies.Request.Create.Enforcement,
        conditions: GitHub.ActionsPolicyOrgConditions? = nil,
        rules: [GitHub.ActionsRule]? = nil
    ) async throws(GitHub.Failure) -> GitHub.ActionsPolicy {
        try await self.contract.orgs.actions.policies.create(
            org: self.org,
            GitHubContracts1.Orgs.Actions.Policies.Request.Create(name: name, enforcement: enforcement, conditions: conditions, rules: rules)
        )
    }
}
