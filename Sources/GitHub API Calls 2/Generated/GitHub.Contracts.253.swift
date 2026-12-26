public import Coder
public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_6
public import GitHub_Types
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3339

extension GitHub.Path.Repos.Item {
    public struct Notifications: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
    }
}

extension GitHub.Path.Repos.Item {
    public var notifications: GitHub.Path.Repos.Item.Notifications { .init(contract: contract, owner: owner, repo: repo) }
}

extension GitHub.Path.Repos.Item.Notifications {
    public func list(
        all: Bool? = nil,
        isDone: Bool? = nil,
        participating: Bool? = nil,
        since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        before: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        perPage: Int64? = nil,
        page: Int64? = nil
    ) async throws(GitHub.Failure) -> [GitHub.Thread] {
        try await self.contract.repos.notifications.list(
            owner: self.owner,
            repo: self.repo,
            GitHubContracts6.Repos.Notifications.Request.ListQuery(all: all, isDone: isDone, participating: participating, since: since, before: before, perPage: perPage, page: page)
        ).body
    }

    public func replace(lastReadAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) async throws(GitHub.Failure) -> GitHubContracts6.Repos.Notifications.Reply.Replace? {
        try await self.contract.repos.notifications.replace(owner: self.owner, repo: self.repo, GitHubContracts6.Repos.Notifications.Request.Replace(lastReadAt: lastReadAt)).body
    }

    public func listReply(
        all: Bool? = nil,
        isDone: Bool? = nil,
        participating: Bool? = nil,
        since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        before: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        perPage: Int64? = nil,
        page: Int64? = nil
    ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts6.Repos.Notifications.Reply.ListHeaders, [GitHub.Thread]> {
        try await self.contract.repos.notifications.list(
            owner: self.owner,
            repo: self.repo,
            GitHubContracts6.Repos.Notifications.Request.ListQuery(all: all, isDone: isDone, participating: participating, since: since, before: before, perPage: perPage, page: page)
        )
    }

    public func replaceReply(
        lastReadAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(GitHub.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, GitHubContracts6.Repos.Notifications.Reply.Replace?> {
        try await self.contract.repos.notifications.replace(owner: self.owner, repo: self.repo, GitHubContracts6.Repos.Notifications.Request.Replace(lastReadAt: lastReadAt))
    }
}
