public import GitHub
public import GitHub_API_Calls_1
public import GitHub_API_Calls_2
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_5
public import GitHub_Types
public import GitHub_Types_1
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path.Repos.Item.CheckRun {
    public struct Annotations: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
        package let checkRunId: Int64
    }
}

extension GitHub.Path.Repos.Item.CheckRun {
    public var annotations: GitHub.Path.Repos.Item.CheckRun.Annotations { .init(contract: contract, owner: owner, repo: repo, checkRunId: checkRunId) }
}

extension GitHub.Path.Repos.Item.CheckRun.Annotations {
    public func list(perPage: Int64? = nil, page: Int64? = nil) async throws(GitHub.Failure) -> [GitHub.CheckAnnotation] {
        try await self.contract.repos.checkRuns.annotations.list(
            owner: self.owner,
            repo: self.repo,
            checkRunId: self.checkRunId,
            GitHubContracts5.Repos.CheckRuns.Annotations.Request.ListQuery(perPage: perPage, page: page)
        ).body
    }

    public func listReply(
        perPage: Int64? = nil,
        page: Int64? = nil
    ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts5.Repos.CheckRuns.Annotations.Reply.ListHeaders, [GitHub.CheckAnnotation]> {
        try await self.contract.repos.checkRuns.annotations.list(
            owner: self.owner,
            repo: self.repo,
            checkRunId: self.checkRunId,
            GitHubContracts5.Repos.CheckRuns.Annotations.Request.ListQuery(perPage: perPage, page: page)
        )
    }
}
