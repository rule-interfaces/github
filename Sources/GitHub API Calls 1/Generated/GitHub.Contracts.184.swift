public import GitHub
public import GitHub_API_Contracts_1
import GitHub_API_Contracts_12
public import GitHub_Types
public import GitHub_Types_1

extension GitHub.Path.Orgs.Item.CodeScanning {
    public struct AiScan: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
    }
}

extension GitHub.Path.Orgs.Item.CodeScanning {
    public var aiScan: GitHub.Path.Orgs.Item.CodeScanning.AiScan { .init(contract: contract, org: org) }
}

extension GitHub.Path.Orgs.Item.CodeScanning.AiScan {
    public func get() async throws(GitHub.Failure) -> GitHub.CodeScanningAiScanOrgSettings { try await self.contract.orgs.codeScanning.aiScan.get(org: self.org) }

    public func update(
        prScan: GitHubContracts1.Orgs.CodeScanning.AiScan.Request.Update.PrScan? = nil,
        repositoryScan: GitHubContracts1.Orgs.CodeScanning.AiScan.Request.Update.RepositoryScan? = nil
    ) async throws(GitHub.Failure) -> GitHub.CodeScanningAiScanOrgSettings {
        try await self.contract.orgs.codeScanning.aiScan.update(org: self.org, GitHubContracts1.Orgs.CodeScanning.AiScan.Request.Update(prScan: prScan, repositoryScan: repositoryScan))
    }
}
