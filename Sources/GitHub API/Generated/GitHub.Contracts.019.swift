public import Coder
public import GitHub
public import GitHub_API_Calls_1
public import GitHub_API_Calls_2
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_5
public import GitHub_Types
public import IETF_RFC_3339

extension GitHub.Path.Repos.Item {
    public struct CheckRun: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
        package let checkRunId: Int64
    }
}

extension GitHub.Path.Repos.Item {
    public func checkRun(_ checkRunId: Int64) -> GitHub.Path.Repos.Item.CheckRun { .init(contract: contract, owner: owner, repo: repo, checkRunId: checkRunId) }
}

extension GitHub.Path.Repos.Item.CheckRun {
    public func get() async throws(GitHub.Failure) -> GitHub.CheckRun { try await self.contract.repos.checkRuns.get(owner: self.owner, repo: self.repo, checkRunId: self.checkRunId) }

    public func update(
        name: Swift.String? = nil,
        detailsUrl: Swift.String? = nil,
        externalId: Swift.String? = nil,
        startedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        status: GitHubContracts5.Repos.CheckRuns.Request.Update.Status? = nil,
        conclusion: GitHubContracts5.Repos.CheckRuns.Request.Update.Conclusion? = nil,
        completedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        output: GitHubContracts5.Repos.CheckRuns.Request.Update.Output? = nil,
        actions: [GitHubContracts5.Repos.CheckRuns.Request.Update.Actions]? = nil
    ) async throws(GitHub.Failure) -> GitHub.CheckRun {
        try await self.contract.repos.checkRuns.update(
            owner: self.owner,
            repo: self.repo,
            checkRunId: self.checkRunId,
            GitHubContracts5.Repos.CheckRuns.Request.Update(
                name: name,
                detailsUrl: detailsUrl,
                externalId: externalId,
                startedAt: startedAt,
                status: status,
                conclusion: conclusion,
                completedAt: completedAt,
                output: output,
                actions: actions
            )
        )
    }

    public func rerequest() async throws(GitHub.Failure) { try await self.contract.repos.checkRuns.rerequest(owner: self.owner, repo: self.repo, checkRunId: self.checkRunId) }
}
