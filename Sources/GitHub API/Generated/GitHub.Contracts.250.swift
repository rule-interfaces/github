public import GitHub
public import GitHub_API_Calls_1
public import GitHub_API_Contracts_8
public import GitHub_Types

extension GitHub.Path {
    public struct Code: Sendable {
        package let contract: GitHubContracts.API
        package let code: Swift.String
    }
}

extension GitHub.Path {
    public func code(_ code: Swift.String) -> GitHub.Path.Code { .init(contract: contract, code: code) }
}

extension GitHub.Path.Code {
    public func conversions() async throws(GitHub.Failure) -> GitHubContracts8.AppManifests.Reply.Conversions { try await self.contract.appManifests.conversions(code: self.code) }
}
