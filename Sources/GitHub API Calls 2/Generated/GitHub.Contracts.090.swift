public import GitHub
public import GitHub_API_Calls_1

extension GitHub.Path.Repos.Item.Actions.Job {
    public struct Step: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
        package let jobId: Int64
        package let stepNumber: Int64
    }
}

extension GitHub.Path.Repos.Item.Actions.Job {
    public func step(_ stepNumber: Int64) -> GitHub.Path.Repos.Item.Actions.Job.Step { .init(contract: contract, owner: owner, repo: repo, jobId: jobId, stepNumber: stepNumber) }
}
