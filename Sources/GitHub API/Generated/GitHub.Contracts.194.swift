public import GitHub
public import GitHub_API_Calls_1
public import GitHub_API_Contracts_10
public import GitHub_Types
public import GitHub_Types_2
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path.Users.Item {
    public struct CopilotSpaces: Sendable {
        package let contract: GitHubContracts.API
        package let username: Swift.String
    }
}

extension GitHub.Path.Users.Item {
    public var copilotSpaces: GitHub.Path.Users.Item.CopilotSpaces { .init(contract: contract, username: username) }
}

extension GitHub.Path.Users.Item.CopilotSpaces {
    public func get(perPage: Int64? = nil, before: Swift.String? = nil, after: Swift.String? = nil) async throws(GitHub.Failure) -> GitHubContracts10.Users.CopilotSpaces.Reply.GetUsernameQuery {
        try await self.contract.users.copilotSpaces.get(username: self.username, GitHubContracts10.Users.CopilotSpaces.Request.GetUsernameQuery(perPage: perPage, before: before, after: after)).body
    }

    public func create(
        name: Swift.String,
        description: Swift.String? = nil,
        generalInstructions: Swift.String? = nil,
        baseRole: GitHubContracts10.Users.CopilotSpaces.Request.Create.BaseRole? = nil,
        resourcesAttributes: [GitHubContracts10.Users.CopilotSpaces.Request.Create.ResourcesAttributes]? = nil
    ) async throws(GitHub.Failure) -> GitHub.CopilotSpace {
        try await self.contract.users.copilotSpaces.create(
            username: self.username,
            GitHubContracts10.Users.CopilotSpaces.Request.Create(
                name: name,
                description: description,
                generalInstructions: generalInstructions,
                baseRole: baseRole,
                resourcesAttributes: resourcesAttributes
            )
        )
    }

    public func getReply(
        perPage: Int64? = nil,
        before: Swift.String? = nil,
        after: Swift.String? = nil
    ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts10.Users.CopilotSpaces.Reply.GetUsernameQueryHeaders, GitHubContracts10.Users.CopilotSpaces.Reply.GetUsernameQuery> {
        try await self.contract.users.copilotSpaces.get(username: self.username, GitHubContracts10.Users.CopilotSpaces.Request.GetUsernameQuery(perPage: perPage, before: before, after: after))
    }
}
