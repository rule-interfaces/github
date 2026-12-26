public import GitHub
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_2
public import GitHub_Types
public import GitHub_Types_1
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path.Orgs.Item.Codespaces {
    public struct Secret: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
        package let secretName: Swift.String
    }
}

extension GitHub.Path.Orgs.Item.Codespaces {
    public func secret(_ secretName: Swift.String) -> GitHub.Path.Orgs.Item.Codespaces.Secret { .init(contract: contract, org: org, secretName: secretName) }
}

extension GitHub.Path.Orgs.Item.Codespaces.Secret {
    public func get() async throws(GitHub.Failure) -> GitHub.CodespacesOrgSecret { try await self.contract.orgs.codespaces.secrets.get(org: self.org, secretName: self.secretName).body }

    public func replace(
        visibility: GitHubContracts2.Orgs.Codespaces.Secrets.Request.Replace.Visibility,
        encryptedValue: Swift.String? = nil,
        keyId: Swift.String? = nil,
        selectedRepositoryIds: [Int64]? = nil
    ) async throws(GitHub.Failure) {
        _ = try await self.contract.orgs.codespaces.secrets.replace(
            org: self.org,
            secretName: self.secretName,
            GitHubContracts2.Orgs.Codespaces.Secrets.Request.Replace(visibility: visibility, encryptedValue: encryptedValue, keyId: keyId, selectedRepositoryIds: selectedRepositoryIds)
        )
    }

    public func delete() async throws(GitHub.Failure) { try await self.contract.orgs.codespaces.secrets.delete(org: self.org, secretName: self.secretName) }

    public func getReply() async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts2.Orgs.Codespaces.Secrets.Reply.GetHeaders, GitHub.CodespacesOrgSecret> {
        try await self.contract.orgs.codespaces.secrets.get(org: self.org, secretName: self.secretName)
    }

    public func replaceReply(
        visibility: GitHubContracts2.Orgs.Codespaces.Secrets.Request.Replace.Visibility,
        encryptedValue: Swift.String? = nil,
        keyId: Swift.String? = nil,
        selectedRepositoryIds: [Int64]? = nil
    ) async throws(GitHub.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, HTTP.Reply.Nothing> {
        try await self.contract.orgs.codespaces.secrets.replace(
            org: self.org,
            secretName: self.secretName,
            GitHubContracts2.Orgs.Codespaces.Secrets.Request.Replace(visibility: visibility, encryptedValue: encryptedValue, keyId: keyId, selectedRepositoryIds: selectedRepositoryIds)
        )
    }
}
