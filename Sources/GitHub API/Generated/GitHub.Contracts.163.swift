public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_10
public import GitHub_Types
public import GitHub_Types_1

extension GitHub.Path.User.Codespace {
    public struct Export: Sendable {
        package let contract: GitHubContracts.API
        package let codespaceName: Swift.String
        package let exportId: Swift.String
    }
}

extension GitHub.Path.User.Codespace {
    public func export(_ exportId: Swift.String) -> GitHub.Path.User.Codespace.Export { .init(contract: contract, codespaceName: codespaceName, exportId: exportId) }
}

extension GitHub.Path.User.Codespace.Export {
    public func get() async throws(GitHub.Failure) -> GitHub.CodespaceExportDetails { try await self.contract.user.codespaces.exports.get(codespaceName: self.codespaceName, exportId: self.exportId) }
}
