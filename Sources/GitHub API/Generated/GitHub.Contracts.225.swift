public import GitHub
public import GitHub_API_Calls_1
public import GitHub_API_Contracts_10
public import GitHub_Types
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path.Users.Item {
    public struct Project: Sendable {
        package let contract: GitHubContracts.API
        package let username: Swift.String
        package let projectNumber: Int64
    }
}

extension GitHub.Path.Users.Item {
    public func project(_ projectNumber: Int64) -> GitHub.Path.Users.Item.Project { .init(contract: contract, username: username, projectNumber: projectNumber) }
}

extension GitHub.Path.Users.Item.Project {
    public func get() async throws(GitHub.Failure) -> GitHub.ProjectsV2 { try await self.contract.users.projectsV2.get(username: self.username, projectNumber: self.projectNumber).body }

    public func getReply() async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts10.Users.ProjectsV2.Reply.GetHeaders, GitHub.ProjectsV2> {
        try await self.contract.users.projectsV2.get(username: self.username, projectNumber: self.projectNumber)
    }
}
