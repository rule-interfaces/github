public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_5
public import GitHub_Types
public import GitHub_Types_1
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path.Repos.Item.CodeQuality {
    public struct Setup: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
    }
}

extension GitHub.Path.Repos.Item.CodeQuality {
    public var setup: GitHub.Path.Repos.Item.CodeQuality.Setup { .init(contract: contract, owner: owner, repo: repo) }
}

extension GitHub.Path.Repos.Item.CodeQuality.Setup {
    public func get() async throws(GitHub.Failure) -> GitHub.CodeQualitySetup { try await self.contract.repos.codeQuality.setup.get(owner: self.owner, repo: self.repo) }

    public func update(
        state: GitHubContracts5.Repos.CodeQuality.Setup.Request.Update.State? = nil,
        runnerType: GitHubContracts5.Repos.CodeQuality.Setup.Request.Update.RunnerType? = nil,
        runnerLabel: Swift.String? = nil,
        languages: [GitHubContracts5.Repos.CodeQuality.Setup.Request.Update.Languages]? = nil,
        aiFindingsOption: GitHubContracts5.Repos.CodeQuality.Setup.Request.Update.AiFindingsOption? = nil
    ) async throws(GitHub.Failure) -> GitHubContracts5.Repos.CodeQuality.Setup.Reply.UpdateReply {
        try await self.contract.repos.codeQuality.setup.update(
            owner: self.owner,
            repo: self.repo,
            GitHubContracts5.Repos.CodeQuality.Setup.Request.Update(state: state, runnerType: runnerType, runnerLabel: runnerLabel, languages: languages, aiFindingsOption: aiFindingsOption)
        ).body
    }

    public func updateReply(
        state: GitHubContracts5.Repos.CodeQuality.Setup.Request.Update.State? = nil,
        runnerType: GitHubContracts5.Repos.CodeQuality.Setup.Request.Update.RunnerType? = nil,
        runnerLabel: Swift.String? = nil,
        languages: [GitHubContracts5.Repos.CodeQuality.Setup.Request.Update.Languages]? = nil,
        aiFindingsOption: GitHubContracts5.Repos.CodeQuality.Setup.Request.Update.AiFindingsOption? = nil
    ) async throws(GitHub.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, GitHubContracts5.Repos.CodeQuality.Setup.Reply.UpdateReply> {
        try await self.contract.repos.codeQuality.setup.update(
            owner: self.owner,
            repo: self.repo,
            GitHubContracts5.Repos.CodeQuality.Setup.Request.Update(state: state, runnerType: runnerType, runnerLabel: runnerLabel, languages: languages, aiFindingsOption: aiFindingsOption)
        )
    }
}
