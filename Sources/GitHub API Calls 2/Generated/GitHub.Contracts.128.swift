public import Coder
public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_5
public import GitHub_Types
public import IETF_RFC_3339

extension GitHub.Path.Repos.Item {
    public struct CheckRuns: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
    }
}

extension GitHub.Path.Repos.Item {
    public var checkRuns: GitHub.Path.Repos.Item.CheckRuns { .init(contract: contract, owner: owner, repo: repo) }
}

extension GitHub.Path.Repos.Item.CheckRuns {
    public func create(
        name: Swift.String,
        headSha: Swift.String,
        detailsUrl: Swift.String? = nil,
        externalId: Swift.String? = nil,
        status: GitHubContracts5.Repos.CheckRuns.Request.Create.Status? = nil,
        startedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        conclusion: GitHubContracts5.Repos.CheckRuns.Request.Create.Conclusion? = nil,
        completedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        output: GitHubContracts5.Repos.CheckRuns.Request.Create.Output? = nil,
        actions: [GitHubContracts5.Repos.CheckRuns.Request.Create.Actions]? = nil
    ) async throws(GitHub.Failure) -> GitHub.CheckRun {
        try await self.contract.repos.checkRuns.create(
            owner: self.owner,
            repo: self.repo,
            GitHubContracts5.Repos.CheckRuns.Request.Create(
                name: name,
                headSha: headSha,
                detailsUrl: detailsUrl,
                externalId: externalId,
                status: status,
                startedAt: startedAt,
                conclusion: conclusion,
                completedAt: completedAt,
                output: output,
                actions: actions
            )
        )
    }
}
