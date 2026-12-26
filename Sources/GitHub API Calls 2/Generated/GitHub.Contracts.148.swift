public import Coder
public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
import GitHub_API_Contracts_5
public import GitHub_Types
public import GitHub_Types_1
public import IETF_RFC_3339
public import IETF_RFC_3986

extension GitHub.Path.Repos.Item.CodeScanning {
    public struct Sarifs: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
    }
}

extension GitHub.Path.Repos.Item.CodeScanning {
    public var sarifs: GitHub.Path.Repos.Item.CodeScanning.Sarifs { .init(contract: contract, owner: owner, repo: repo) }
}

extension GitHub.Path.Repos.Item.CodeScanning.Sarifs {
    public func create(
        commitSha: Swift.String,
        ref: Swift.String,
        sarif: Swift.String,
        checkoutUri: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        startedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        toolName: Swift.String? = nil,
        validate: Bool? = nil
    ) async throws(GitHub.Failure) -> GitHub.CodeScanningSarifsReceipt {
        try await self.contract.repos.codeScanning.sarifs.create(
            owner: self.owner,
            repo: self.repo,
            GitHubContracts5.Repos.CodeScanning.Sarifs.Request.Create(
                commitSha: commitSha,
                ref: ref,
                sarif: sarif,
                checkoutUri: checkoutUri,
                startedAt: startedAt,
                toolName: toolName,
                validate: validate
            )
        )
    }
}
