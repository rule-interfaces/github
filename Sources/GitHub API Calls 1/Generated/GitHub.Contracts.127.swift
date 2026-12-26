public import GitHub
public import GitHub_API_Contracts_1
import GitHub_API_Contracts_12
public import GitHub_Types

extension GitHub.Path.Orgs.Item.Actions.Runners {
    public struct GenerateJitconfig: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
    }
}

extension GitHub.Path.Orgs.Item.Actions.Runners {
    public var generateJitconfig: GitHub.Path.Orgs.Item.Actions.Runners.GenerateJitconfig { .init(contract: contract, org: org) }
}

extension GitHub.Path.Orgs.Item.Actions.Runners.GenerateJitconfig {
    public func create(
        name: Swift.String,
        runnerGroupId: Int64,
        labels: [Swift.String],
        workFolder: Swift.String? = nil
    ) async throws(GitHub.Failure) -> GitHubContracts1.Orgs.Actions.Runners.GenerateJitconfig.Reply.Create {
        try await self.contract.orgs.actions.runners.generateJitconfig.create(
            org: self.org,
            GitHubContracts1.Orgs.Actions.Runners.GenerateJitconfig.Request.Create(name: name, runnerGroupId: runnerGroupId, labels: labels, workFolder: workFolder)
        )
    }
}
