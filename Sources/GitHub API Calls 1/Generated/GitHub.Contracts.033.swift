public import Coder
public import GitHub
public import GitHub_API_Contracts_8
public import GitHub_Types
public import GitHub_Types_2
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3339

extension GitHub.Path.App {
    public struct Installations: Sendable {
        package let contract: GitHubContracts.API
    }
}

extension GitHub.Path.App {
    public var installations: GitHub.Path.App.Installations { .init(contract: contract) }
}

extension GitHub.Path.App.Installations {
    public func list(
        perPage: Int64? = nil,
        page: Int64? = nil,
        since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        outdated: Swift.String? = nil
    ) async throws(GitHub.Failure) -> [GitHub.Installation] {
        try await self.contract.app.installations.list(GitHubContracts8.App.Installations.Request.ListQuery(perPage: perPage, page: page, since: since, outdated: outdated)).body
    }

    public func listReply(
        perPage: Int64? = nil,
        page: Int64? = nil,
        since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        outdated: Swift.String? = nil
    ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts8.App.Installations.Reply.ListHeaders, [GitHub.Installation]> {
        try await self.contract.app.installations.list(GitHubContracts8.App.Installations.Request.ListQuery(perPage: perPage, page: page, since: since, outdated: outdated))
    }
}
