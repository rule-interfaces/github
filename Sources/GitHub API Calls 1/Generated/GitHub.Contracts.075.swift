public import Byte
public import GitHub
import GitHub_API_Contracts_9
public import GitHub_Types

extension GitHub.Path {
    public struct Octocat: Sendable {
        package let contract: GitHubContracts.API
    }
}

extension GitHub.Path {
    public var octocat: GitHub.Path.Octocat { .init(contract: contract) }
}

extension GitHub.Path.Octocat {
    public func get(s: Swift.String? = nil) async throws(GitHub.Failure) -> [Byte] { try await self.contract.octocat.get(GitHubContracts9.Octocat.Request.GetQuery(s: s)) }
}
