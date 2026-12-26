public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_10
public import GitHub_Types
public import GitHub_Types_1

extension GitHub.Path.User.Codespace {
    public struct Exports: Sendable {
        package let contract: GitHubContracts.API
        package let codespaceName: Swift.String
    }
}

extension GitHub.Path.User.Codespace {
    public var exports: GitHub.Path.User.Codespace.Exports { .init(contract: contract, codespaceName: codespaceName) }
}

extension GitHub.Path.User.Codespace.Exports {
    public func create() async throws(GitHub.Failure) -> GitHub.CodespaceExportDetails { try await self.contract.user.codespaces.exports.create(codespaceName: self.codespaceName) }
}
