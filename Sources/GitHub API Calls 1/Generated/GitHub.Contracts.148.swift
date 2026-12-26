public import GitHub
public import GitHub_API_Contracts_1
import GitHub_API_Contracts_12
public import GitHub_Types
public import GitHub_Types_1
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path.Orgs.Item.Actions {
    public struct Secret: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
        package let secretName: Swift.String
    }
}

extension GitHub.Path.Orgs.Item.Actions {
    public func secret(_ secretName: Swift.String) -> GitHub.Path.Orgs.Item.Actions.Secret { .init(contract: contract, org: org, secretName: secretName) }
}

extension GitHub.Path.Orgs.Item.Actions.Secret {
    public func get() async throws(GitHub.Failure) -> GitHub.OrganizationActionsSecret { try await self.contract.orgs.actions.secrets.get(org: self.org, secretName: self.secretName) }

    public func replace(
        encryptedValue: Swift.String,
        keyId: Swift.String,
        visibility: GitHubContracts1.Orgs.Actions.Secrets.Request.Replace.Visibility,
        selectedRepositoryIds: [Int64]? = nil
    ) async throws(GitHub.Failure) {
        _ = try await self.contract.orgs.actions.secrets.replace(
            org: self.org,
            secretName: self.secretName,
            GitHubContracts1.Orgs.Actions.Secrets.Request.Replace(encryptedValue: encryptedValue, keyId: keyId, visibility: visibility, selectedRepositoryIds: selectedRepositoryIds)
        )
    }

    public func delete() async throws(GitHub.Failure) { try await self.contract.orgs.actions.secrets.delete(org: self.org, secretName: self.secretName) }

    public func replaceReply(
        encryptedValue: Swift.String,
        keyId: Swift.String,
        visibility: GitHubContracts1.Orgs.Actions.Secrets.Request.Replace.Visibility,
        selectedRepositoryIds: [Int64]? = nil
    ) async throws(GitHub.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, HTTP.Reply.Nothing> {
        try await self.contract.orgs.actions.secrets.replace(
            org: self.org,
            secretName: self.secretName,
            GitHubContracts1.Orgs.Actions.Secrets.Request.Replace(encryptedValue: encryptedValue, keyId: keyId, visibility: visibility, selectedRepositoryIds: selectedRepositoryIds)
        )
    }
}
