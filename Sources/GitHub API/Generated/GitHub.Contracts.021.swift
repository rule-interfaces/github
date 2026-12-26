public import GitHub
public import GitHub_API_Calls_1
public import GitHub_API_Calls_2
import GitHub_API_Contracts_12
import GitHub_API_Contracts_5
public import GitHub_Types

extension GitHub.Path.Repos.Item {
    public struct CheckSuite: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
        package let checkSuiteId: Int64
    }
}

extension GitHub.Path.Repos.Item {
    public func checkSuite(_ checkSuiteId: Int64) -> GitHub.Path.Repos.Item.CheckSuite { .init(contract: contract, owner: owner, repo: repo, checkSuiteId: checkSuiteId) }
}

extension GitHub.Path.Repos.Item.CheckSuite {
    public func get() async throws(GitHub.Failure) -> GitHub.CheckSuite { try await self.contract.repos.checkSuites.get(owner: self.owner, repo: self.repo, checkSuiteId: self.checkSuiteId) }

    public func rerequest() async throws(GitHub.Failure) { try await self.contract.repos.checkSuites.rerequest(owner: self.owner, repo: self.repo, checkSuiteId: self.checkSuiteId) }
}
