public import GitHub
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_2
public import GitHub_Types

extension GitHub.Path.Orgs.Item.Codespaces {
    public struct Access: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
    }
}

extension GitHub.Path.Orgs.Item.Codespaces {
    public var access: GitHub.Path.Orgs.Item.Codespaces.Access { .init(contract: contract, org: org) }
}

extension GitHub.Path.Orgs.Item.Codespaces.Access {
    public func replace(visibility: GitHubContracts2.Orgs.Codespaces.Access.Request.Replace.Visibility, selectedUsernames: [Swift.String]? = nil) async throws(GitHub.Failure) {
        try await self.contract.orgs.codespaces.access.replace(org: self.org, GitHubContracts2.Orgs.Codespaces.Access.Request.Replace(visibility: visibility, selectedUsernames: selectedUsernames))
    }
}
