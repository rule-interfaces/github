public import GitHub
import GitHub_API_Contracts_12
import GitHub_API_Contracts_2
public import GitHub_Types
public import JSON

extension GitHub.Path.Orgs.Item.Members.Item {
    public struct Codespace: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
        package let username: Swift.String
        package let codespaceName: Swift.String
    }
}

extension GitHub.Path.Orgs.Item.Members.Item {
    public func codespace(_ codespaceName: Swift.String) -> GitHub.Path.Orgs.Item.Members.Item.Codespace { .init(contract: contract, org: org, username: username, codespaceName: codespaceName) }
}

extension GitHub.Path.Orgs.Item.Members.Item.Codespace {
    public func delete() async throws(GitHub.Failure) -> JSON { try await self.contract.orgs.members.codespaces.delete(org: self.org, username: self.username, codespaceName: self.codespaceName) }

    public func stop() async throws(GitHub.Failure) -> GitHub.Codespace {
        try await self.contract.orgs.members.codespaces.stop(org: self.org, username: self.username, codespaceName: self.codespaceName)
    }
}
