public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_9
public import GitHub_Types

extension GitHub.Path.Team.Members {
    public struct Item: Sendable {
        package let contract: GitHubContracts.API
        package let teamId: Int64
        package let username: Swift.String
    }
}

extension GitHub.Path.Team.Members {
    public func callAsFunction(_ username: Swift.String) -> GitHub.Path.Team.Members.Item { .init(contract: contract, teamId: teamId, username: username) }
}

extension GitHub.Path.Team.Members.Item {
    public func get() async throws(GitHub.Failure) { try await self.contract.teams.members.get(teamId: self.teamId, username: self.username) }

    public func replace() async throws(GitHub.Failure) { try await self.contract.teams.members.replace(teamId: self.teamId, username: self.username) }

    public func delete() async throws(GitHub.Failure) { try await self.contract.teams.members.delete(teamId: self.teamId, username: self.username) }
}
