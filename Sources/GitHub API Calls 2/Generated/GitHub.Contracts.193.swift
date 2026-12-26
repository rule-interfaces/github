public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
import GitHub_API_Contracts_5
public import GitHub_Types
public import GitHub_Types_2
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path.Repos.Item.Dependabot.Updates {
    public struct Group: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
        package let groupName: Swift.String
    }
}

extension GitHub.Path.Repos.Item.Dependabot.Updates {
    public func group(_ groupName: Swift.String) -> GitHub.Path.Repos.Item.Dependabot.Updates.Group { .init(contract: contract, owner: owner, repo: repo, groupName: groupName) }
}

extension GitHub.Path.Repos.Item.Dependabot.Updates.Group {
    public func update() async throws(GitHub.Failure) -> GitHub.DependabotMultiEcosystemGroupUpdate {
        try await self.contract.repos.dependabot.updates.multiEcosystemGroups.update(owner: self.owner, repo: self.repo, groupName: self.groupName).body
    }

    public func updateReply() async throws(GitHub.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, GitHub.DependabotMultiEcosystemGroupUpdate> {
        try await self.contract.repos.dependabot.updates.multiEcosystemGroups.update(owner: self.owner, repo: self.repo, groupName: self.groupName)
    }
}
