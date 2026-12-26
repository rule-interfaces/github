public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_7
public import GitHub_Types
public import GitHub_Types_2

extension GitHub.Path.Repos.Item.SecretScanning {
    public struct PushProtectionBypasses: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
    }
}

extension GitHub.Path.Repos.Item.SecretScanning {
    public var pushProtectionBypasses: GitHub.Path.Repos.Item.SecretScanning.PushProtectionBypasses { .init(contract: contract, owner: owner, repo: repo) }
}

extension GitHub.Path.Repos.Item.SecretScanning.PushProtectionBypasses {
    public func create(
        reason: GitHubContracts7.Repos.SecretScanning.PushProtectionBypasses.Request.Create.Reason,
        placeholderId: Swift.String
    ) async throws(GitHub.Failure) -> GitHub.SecretScanningPushProtectionBypass {
        try await self.contract.repos.secretScanning.pushProtectionBypasses.create(
            owner: self.owner,
            repo: self.repo,
            GitHubContracts7.Repos.SecretScanning.PushProtectionBypasses.Request.Create(reason: reason, placeholderId: placeholderId)
        )
    }
}
