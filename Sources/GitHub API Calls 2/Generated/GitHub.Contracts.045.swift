public import GitHub
public import GitHub_API_Calls_1
public import GitHub_API_Contracts_9
public import GitHub_Types
public import GitHub_Types_2
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path {
    public struct RateLimit: Sendable {
        package let contract: GitHubContracts.API
    }
}

extension GitHub.Path {
    public var rateLimit: GitHub.Path.RateLimit { .init(contract: contract) }
}

extension GitHub.Path.RateLimit {
    public func get() async throws(GitHub.Failure) -> GitHub.RateLimitOverview { try await self.contract.rateLimit.get().body }

    public func getReply() async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts9.RateLimit.Reply.GetHeaders, GitHub.RateLimitOverview> { try await self.contract.rateLimit.get() }
}
