public import GitHub
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_2
public import GitHub_Types
public import GitHub_Types_1
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path.Orgs.Item.Dependabot {
    public struct Secret: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
        package let secretName: Swift.String
    }
}

extension GitHub.Path.Orgs.Item.Dependabot {
    public func secret(_ secretName: Swift.String) -> GitHub.Path.Orgs.Item.Dependabot.Secret { .init(contract: contract, org: org, secretName: secretName) }
}

extension GitHub.Path.Orgs.Item.Dependabot.Secret {
    public func get() async throws(GitHub.Failure) -> GitHub.OrganizationDependabotSecret { try await self.contract.orgs.dependabot.secrets.get(org: self.org, secretName: self.secretName) }

    public func replace(
        visibility: GitHubContracts2.Orgs.Dependabot.Secrets.Request.Replace.Visibility,
        encryptedValue: Swift.String? = nil,
        keyId: Swift.String? = nil,
        selectedRepositoryIds: [GitHubContracts2.Orgs.Dependabot.Secrets.Request.Replace.SelectedRepositoryIds]? = nil
    ) async throws(GitHub.Failure) {
        _ = try await self.contract.orgs.dependabot.secrets.replace(
            org: self.org,
            secretName: self.secretName,
            GitHubContracts2.Orgs.Dependabot.Secrets.Request.Replace(visibility: visibility, encryptedValue: encryptedValue, keyId: keyId, selectedRepositoryIds: selectedRepositoryIds)
        )
    }

    public func delete() async throws(GitHub.Failure) { try await self.contract.orgs.dependabot.secrets.delete(org: self.org, secretName: self.secretName) }

    public func replaceReply(
        visibility: GitHubContracts2.Orgs.Dependabot.Secrets.Request.Replace.Visibility,
        encryptedValue: Swift.String? = nil,
        keyId: Swift.String? = nil,
        selectedRepositoryIds: [GitHubContracts2.Orgs.Dependabot.Secrets.Request.Replace.SelectedRepositoryIds]? = nil
    ) async throws(GitHub.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, HTTP.Reply.Nothing> {
        try await self.contract.orgs.dependabot.secrets.replace(
            org: self.org,
            secretName: self.secretName,
            GitHubContracts2.Orgs.Dependabot.Secrets.Request.Replace(visibility: visibility, encryptedValue: encryptedValue, keyId: keyId, selectedRepositoryIds: selectedRepositoryIds)
        )
    }
}
