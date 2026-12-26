public import GitHub
public import GitHub_API_Calls_1

extension GitHub.Path.Repos.Item.Actions.Job {
    public struct Steps: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
        package let jobId: Int64
    }
}

extension GitHub.Path.Repos.Item.Actions.Job {
    public var steps: GitHub.Path.Repos.Item.Actions.Job.Steps { .init(contract: contract, owner: owner, repo: repo, jobId: jobId) }
}
