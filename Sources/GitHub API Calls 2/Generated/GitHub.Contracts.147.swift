public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_5
public import GitHub_Types
public import GitHub_Types_1
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path.Repos.Item.CodeScanning {
    public struct DefaultSetup: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
    }
}

extension GitHub.Path.Repos.Item.CodeScanning {
    public var defaultSetup: GitHub.Path.Repos.Item.CodeScanning.DefaultSetup { .init(contract: contract, owner: owner, repo: repo) }
}

extension GitHub.Path.Repos.Item.CodeScanning.DefaultSetup {
    public func get() async throws(GitHub.Failure) -> GitHub.CodeScanningDefaultSetup { try await self.contract.repos.codeScanning.defaultSetup.get(owner: self.owner, repo: self.repo) }

    public func update(
        state: GitHubContracts5.Repos.CodeScanning.DefaultSetup.Request.Update.State? = nil,
        runnerType: GitHubContracts5.Repos.CodeScanning.DefaultSetup.Request.Update.RunnerType? = nil,
        runnerLabel: Swift.String? = nil,
        querySuite: GitHubContracts5.Repos.CodeScanning.DefaultSetup.Request.Update.QuerySuite? = nil,
        threatModel: GitHubContracts5.Repos.CodeScanning.DefaultSetup.Request.Update.ThreatModel? = nil,
        languages: [GitHubContracts5.Repos.CodeScanning.DefaultSetup.Request.Update.Languages]? = nil
    ) async throws(GitHub.Failure) -> GitHubContracts5.Repos.CodeScanning.DefaultSetup.Reply.UpdateReply {
        try await self.contract.repos.codeScanning.defaultSetup.update(
            owner: self.owner,
            repo: self.repo,
            GitHubContracts5.Repos.CodeScanning.DefaultSetup.Request.Update(
                state: state,
                runnerType: runnerType,
                runnerLabel: runnerLabel,
                querySuite: querySuite,
                threatModel: threatModel,
                languages: languages
            )
        ).body
    }

    public func updateReply(
        state: GitHubContracts5.Repos.CodeScanning.DefaultSetup.Request.Update.State? = nil,
        runnerType: GitHubContracts5.Repos.CodeScanning.DefaultSetup.Request.Update.RunnerType? = nil,
        runnerLabel: Swift.String? = nil,
        querySuite: GitHubContracts5.Repos.CodeScanning.DefaultSetup.Request.Update.QuerySuite? = nil,
        threatModel: GitHubContracts5.Repos.CodeScanning.DefaultSetup.Request.Update.ThreatModel? = nil,
        languages: [GitHubContracts5.Repos.CodeScanning.DefaultSetup.Request.Update.Languages]? = nil
    ) async throws(GitHub.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, GitHubContracts5.Repos.CodeScanning.DefaultSetup.Reply.UpdateReply> {
        try await self.contract.repos.codeScanning.defaultSetup.update(
            owner: self.owner,
            repo: self.repo,
            GitHubContracts5.Repos.CodeScanning.DefaultSetup.Request.Update(
                state: state,
                runnerType: runnerType,
                runnerLabel: runnerLabel,
                querySuite: querySuite,
                threatModel: threatModel,
                languages: languages
            )
        )
    }
}
