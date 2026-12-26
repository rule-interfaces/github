public import GitHub
public import GitHub_API_Contracts_9
public import GitHub_Types
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path {
    public struct Markdown: Sendable {
        package let contract: GitHubContracts.API
    }
}

extension GitHub.Path {
    public var markdown: GitHub.Path.Markdown { .init(contract: contract) }
}

extension GitHub.Path.Markdown {
    public func create(text: Swift.String, mode: GitHubContracts9.Markdown.Request.Create.Mode? = nil, context: Swift.String? = nil) async throws(GitHub.Failure) -> Swift.String {
        try await self.contract.markdown.create(GitHubContracts9.Markdown.Request.Create(text: text, mode: mode, context: context)).body
    }

    public func createReply(
        text: Swift.String,
        mode: GitHubContracts9.Markdown.Request.Create.Mode? = nil,
        context: Swift.String? = nil
    ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts9.Markdown.Reply.CreateHeaders, Swift.String> {
        try await self.contract.markdown.create(GitHubContracts9.Markdown.Request.Create(text: text, mode: mode, context: context))
    }
}
