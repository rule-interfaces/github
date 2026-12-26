public import GitHub
public import GitHub_API_Calls_1
public import GitHub_API_Contracts_10
public import GitHub_Types
public import GitHub_Types_1
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path.User {
    public struct InteractionLimits: Sendable {
        package let contract: GitHubContracts.API
    }
}

extension GitHub.Path.User {
    public var interactionLimits: GitHub.Path.User.InteractionLimits { .init(contract: contract) }
}

extension GitHub.Path.User.InteractionLimits {
    public func get() async throws(GitHub.Failure) -> GitHubContracts10.User.InteractionLimits.Reply.Get? { try await self.contract.user.interactionLimits.get().body }

    public func replace(
        limit: GitHubContracts10.User.InteractionLimits.Request.Replace.Limit,
        expiry: GitHubContracts10.User.InteractionLimits.Request.Replace.Expiry? = nil
    ) async throws(GitHub.Failure) -> GitHub.InteractionLimitResponse {
        try await self.contract.user.interactionLimits.replace(GitHubContracts10.User.InteractionLimits.Request.Replace(limit: limit, expiry: expiry))
    }

    public func delete() async throws(GitHub.Failure) { try await self.contract.user.interactionLimits.delete() }

    public func getReply() async throws(GitHub.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, GitHubContracts10.User.InteractionLimits.Reply.Get?> {
        try await self.contract.user.interactionLimits.get()
    }
}
