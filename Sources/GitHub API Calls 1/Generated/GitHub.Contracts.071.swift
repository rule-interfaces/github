public import Coder
public import GitHub
public import GitHub_API_Contracts_9
public import GitHub_Types
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3339

extension GitHub.Path {
    public struct Notifications: Sendable {
        package let contract: GitHubContracts.API
    }
}

extension GitHub.Path {
    public var notifications: GitHub.Path.Notifications { .init(contract: contract) }
}

extension GitHub.Path.Notifications {
    public func list(
        all: Bool? = nil,
        isDone: Bool? = nil,
        participating: Bool? = nil,
        since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        before: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        page: Int64? = nil,
        perPage: Int64? = nil
    ) async throws(GitHub.Failure) -> [GitHub.Thread] {
        try await self.contract.notifications.list(
            GitHubContracts9.Notifications.Request.ListQuery(all: all, isDone: isDone, participating: participating, since: since, before: before, page: page, perPage: perPage)
        ).body
    }

    public func replace(lastReadAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, read: Bool? = nil) async throws(GitHub.Failure) -> GitHubContracts9.Notifications.Reply.Replace? {
        try await self.contract.notifications.replace(GitHubContracts9.Notifications.Request.Replace(lastReadAt: lastReadAt, read: read)).body
    }

    public func listReply(
        all: Bool? = nil,
        isDone: Bool? = nil,
        participating: Bool? = nil,
        since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        before: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        page: Int64? = nil,
        perPage: Int64? = nil
    ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts9.Notifications.Reply.ListHeaders, [GitHub.Thread]> {
        try await self.contract.notifications.list(
            GitHubContracts9.Notifications.Request.ListQuery(all: all, isDone: isDone, participating: participating, since: since, before: before, page: page, perPage: perPage)
        )
    }

    public func replaceReply(
        lastReadAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        read: Bool? = nil
    ) async throws(GitHub.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, GitHubContracts9.Notifications.Reply.Replace?> {
        try await self.contract.notifications.replace(GitHubContracts9.Notifications.Request.Replace(lastReadAt: lastReadAt, read: read))
    }
}
