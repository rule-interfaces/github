public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_6
public import GitHub_Types
public import GitHub_Types_1
public import GitHub_Types_2
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path.Repos.Item.Pages {
    public struct Builds: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
    }
}

extension GitHub.Path.Repos.Item.Pages {
    public var builds: GitHub.Path.Repos.Item.Pages.Builds { .init(contract: contract, owner: owner, repo: repo) }
}

extension GitHub.Path.Repos.Item.Pages.Builds {
    public func list(perPage: Int64? = nil, page: Int64? = nil) async throws(GitHub.Failure) -> [GitHub.PageBuild] {
        try await self.contract.repos.pages.builds.list(owner: self.owner, repo: self.repo, GitHubContracts6.Repos.Pages.Builds.Request.ListQuery(perPage: perPage, page: page)).body
    }

    public func create() async throws(GitHub.Failure) -> GitHub.PageBuildStatus { try await self.contract.repos.pages.builds.create(owner: self.owner, repo: self.repo) }

    public func listReply(perPage: Int64? = nil, page: Int64? = nil) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts6.Repos.Pages.Builds.Reply.ListHeaders, [GitHub.PageBuild]> {
        try await self.contract.repos.pages.builds.list(owner: self.owner, repo: self.repo, GitHubContracts6.Repos.Pages.Builds.Request.ListQuery(perPage: perPage, page: page))
    }
}
