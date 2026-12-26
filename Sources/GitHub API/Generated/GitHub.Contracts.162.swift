public import GitHub
public import GitHub_API_Calls_1
public import GitHub_API_Contracts_10
public import GitHub_Types

extension GitHub.Path.User.Codespace {
    public struct Machines: Sendable {
        package let contract: GitHubContracts.API
        package let codespaceName: Swift.String
    }
}

extension GitHub.Path.User.Codespace {
    public var machines: GitHub.Path.User.Codespace.Machines { .init(contract: contract, codespaceName: codespaceName) }
}

extension GitHub.Path.User.Codespace.Machines {
    public func list() async throws(GitHub.Failure) -> GitHubContracts10.User.Codespaces.Machines.Reply.List {
        try await self.contract.user.codespaces.machines.list(codespaceName: self.codespaceName)
    }
}
