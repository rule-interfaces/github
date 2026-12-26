public import GitHub

extension GitHub.Path.Agents.Repo.Automation {
    public struct Tags: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
        package let automationId: Swift.String
    }
}

extension GitHub.Path.Agents.Repo.Automation {
    public var tags: GitHub.Path.Agents.Repo.Automation.Tags { .init(contract: contract, owner: owner, repo: repo, automationId: automationId) }
}
