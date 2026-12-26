public import GitHub
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_2
public import GitHub_Types

extension GitHub.Path.Orgs.Item.Dependabot.Secret {
    public struct Repositories: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
        package let secretName: Swift.String
    }
}

extension GitHub.Path.Orgs.Item.Dependabot.Secret {
    public var repositories: GitHub.Path.Orgs.Item.Dependabot.Secret.Repositories { .init(contract: contract, org: org, secretName: secretName) }
}

extension GitHub.Path.Orgs.Item.Dependabot.Secret.Repositories {
    public func list(page: Int64? = nil, perPage: Int64? = nil) async throws(GitHub.Failure) -> GitHubContracts2.Orgs.Dependabot.Secrets.Repositories.Reply.List {
        try await self.contract.orgs.dependabot.secrets.repositories.list(
            org: self.org,
            secretName: self.secretName,
            GitHubContracts2.Orgs.Dependabot.Secrets.Repositories.Request.ListQuery(page: page, perPage: perPage)
        )
    }

    public func replace(selectedRepositoryIds: [Int64]) async throws(GitHub.Failure) {
        try await self.contract.orgs.dependabot.secrets.repositories.replace(
            org: self.org,
            secretName: self.secretName,
            GitHubContracts2.Orgs.Dependabot.Secrets.Repositories.Request.ReplaceOrgSecretNameRequest(selectedRepositoryIds: selectedRepositoryIds)
        )
    }
}
