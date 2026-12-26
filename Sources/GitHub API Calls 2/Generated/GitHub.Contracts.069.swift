public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_4
public import GitHub_Types
public import GitHub_Types_1
public import GitHub_Types_2

extension GitHub.Path.Repos.Item.Actions {
    public struct Policies: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
    }
}

extension GitHub.Path.Repos.Item.Actions {
    public var policies: GitHub.Path.Repos.Item.Actions.Policies { .init(contract: contract, owner: owner, repo: repo) }
}

extension GitHub.Path.Repos.Item.Actions.Policies {
    public func list(perPage: Int64? = nil, page: Int64? = nil, hasParents: Bool? = nil) async throws(GitHub.Failure) -> GitHubContracts4.Repos.Actions.Policies.Reply.List {
        try await self.contract.repos.actions.policies.list(
            owner: self.owner,
            repo: self.repo,
            GitHubContracts4.Repos.Actions.Policies.Request.ListQuery(perPage: perPage, page: page, hasParents: hasParents)
        )
    }

    public func create(
        name: Swift.String,
        enforcement: GitHubContracts4.Repos.Actions.Policies.Request.Create.Enforcement,
        conditions: GitHub.ActionsPolicyRepoConditions? = nil,
        rules: [GitHub.ActionsRule]? = nil
    ) async throws(GitHub.Failure) -> GitHub.ActionsPolicy {
        try await self.contract.repos.actions.policies.create(
            owner: self.owner,
            repo: self.repo,
            GitHubContracts4.Repos.Actions.Policies.Request.Create(name: name, enforcement: enforcement, conditions: conditions, rules: rules)
        )
    }
}
