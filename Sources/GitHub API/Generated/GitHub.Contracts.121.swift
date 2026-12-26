public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_10
public import GitHub_Types
public import GitHub_Types_2

extension GitHub.Path.User {
    public struct Blocks: Sendable {
        package let contract: GitHubContracts.API
    }
}

extension GitHub.Path.User {
    public var blocks: GitHub.Path.User.Blocks { .init(contract: contract) }
}

extension GitHub.Path.User.Blocks {
    public func list(perPage: Int64? = nil, page: Int64? = nil) async throws(GitHub.Failure) -> [GitHub.SimpleUser] {
        try await self.contract.user.blocks.list(GitHubContracts10.User.Blocks.Request.ListQuery(perPage: perPage, page: page))
    }
}
