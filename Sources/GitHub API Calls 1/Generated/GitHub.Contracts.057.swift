public import GitHub
public import GitHub_API_Contracts_9
public import GitHub_Types
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path.Markdown {
    public struct Raw: Sendable {
        package let contract: GitHubContracts.API
    }
}

extension GitHub.Path.Markdown {
    public var raw: GitHub.Path.Markdown.Raw { .init(contract: contract) }
}

extension GitHub.Path.Markdown.Raw {
    public func create(_ request: Swift.String) async throws(GitHub.Failure) -> Swift.String { try await self.contract.markdown.raw.create(request).body }

    public func createReply(_ request: Swift.String) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts9.Markdown.Raw.Reply.CreateHeaders, Swift.String> {
        try await self.contract.markdown.raw.create(request)
    }
}
