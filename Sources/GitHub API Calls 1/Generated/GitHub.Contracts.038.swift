public import GitHub
import GitHub_API_Contracts_9
public import GitHub_Types

extension GitHub.Path {
    public struct Classrooms: Sendable {
        package let contract: GitHubContracts.API
    }
}

extension GitHub.Path {
    public var classrooms: GitHub.Path.Classrooms { .init(contract: contract) }
}

extension GitHub.Path.Classrooms {
    public func get() async throws(GitHub.Failure) { try await self.contract.classrooms.get() }
}
