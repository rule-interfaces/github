public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_5
public import GitHub_Types
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path.Repos.Item.Commits.Item {
    public struct CheckSuites: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
        package let ref: Swift.String
    }
}

extension GitHub.Path.Repos.Item.Commits.Item {
    public var checkSuites: GitHub.Path.Repos.Item.Commits.Item.CheckSuites { .init(contract: contract, owner: owner, repo: repo, ref: ref) }
}

extension GitHub.Path.Repos.Item.Commits.Item.CheckSuites {
    public func list(
        appId: Int64? = nil,
        checkName: Swift.String? = nil,
        perPage: Int64? = nil,
        page: Int64? = nil
    ) async throws(GitHub.Failure) -> GitHubContracts5.Repos.Commits.CheckSuites.Reply.List {
        try await self.contract.repos.commits.checkSuites.list(
            owner: self.owner,
            repo: self.repo,
            ref: self.ref,
            GitHubContracts5.Repos.Commits.CheckSuites.Request.ListQuery(appId: appId, checkName: checkName, perPage: perPage, page: page)
        ).body
    }

    public func listReply(
        appId: Int64? = nil,
        checkName: Swift.String? = nil,
        perPage: Int64? = nil,
        page: Int64? = nil
    ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts5.Repos.Commits.CheckSuites.Reply.ListHeaders, GitHubContracts5.Repos.Commits.CheckSuites.Reply.List> {
        try await self.contract.repos.commits.checkSuites.list(
            owner: self.owner,
            repo: self.repo,
            ref: self.ref,
            GitHubContracts5.Repos.Commits.CheckSuites.Request.ListQuery(appId: appId, checkName: checkName, perPage: perPage, page: page)
        )
    }
}
