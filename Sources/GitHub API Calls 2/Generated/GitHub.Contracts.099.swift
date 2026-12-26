public import GitHub
public import GitHub_API_Calls_1

extension GitHub.Path.Repos.Item.Actions.Run {
    public struct Attempts: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
        package let runId: Int64
    }
}

extension GitHub.Path.Repos.Item.Actions.Run {
    public var attempts: GitHub.Path.Repos.Item.Actions.Run.Attempts { .init(contract: contract, owner: owner, repo: repo, runId: runId) }
}
