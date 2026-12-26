public import Coder
public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_3
public import GitHub_Types
public import GitHub_Types_1
public import IETF_RFC_3986

extension GitHub.Path.Orgs.Item {
    public struct Secret: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
        package let secretName: Swift.String
    }
}

extension GitHub.Path.Orgs.Item {
    public func secret(_ secretName: Swift.String) -> GitHub.Path.Orgs.Item.Secret { .init(contract: contract, org: org, secretName: secretName) }
}

extension GitHub.Path.Orgs.Item.Secret {
    public func get() async throws(GitHub.Failure) -> GitHub.OrgPrivateRegistryConfiguration { try await self.contract.orgs.privateRegistries.get(org: self.org, secretName: self.secretName) }

    public func update(
        registryType: GitHubContracts3.Orgs.PrivateRegistries.Request.Update.RegistryType? = nil,
        url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        username: Swift.String? = nil,
        replacesBase: Bool? = nil,
        encryptedValue: Swift.String? = nil,
        keyId: Swift.String? = nil,
        visibility: GitHubContracts3.Orgs.PrivateRegistries.Request.Update.Visibility? = nil,
        selectedRepositoryIds: [Int64]? = nil,
        authType: GitHubContracts3.Orgs.PrivateRegistries.Request.Update.AuthType? = nil,
        tenantId: Swift.String? = nil,
        clientId: Swift.String? = nil,
        awsRegion: Swift.String? = nil,
        accountId: Swift.String? = nil,
        roleName: Swift.String? = nil,
        domain: Swift.String? = nil,
        domainOwner: Swift.String? = nil,
        jfrogOidcProviderName: Swift.String? = nil,
        audience: Swift.String? = nil,
        identityMappingName: Swift.String? = nil,
        namespace: Swift.String? = nil,
        serviceSlug: Swift.String? = nil,
        apiHost: Swift.String? = nil,
        workloadIdentityProvider: Swift.String? = nil,
        serviceAccount: Swift.String? = nil
    ) async throws(GitHub.Failure) {
        try await self.contract.orgs.privateRegistries.update(
            org: self.org,
            secretName: self.secretName,
            GitHubContracts3.Orgs.PrivateRegistries.Request.Update(
                registryType: registryType,
                url: url,
                username: username,
                replacesBase: replacesBase,
                encryptedValue: encryptedValue,
                keyId: keyId,
                visibility: visibility,
                selectedRepositoryIds: selectedRepositoryIds,
                authType: authType,
                tenantId: tenantId,
                clientId: clientId,
                awsRegion: awsRegion,
                accountId: accountId,
                roleName: roleName,
                domain: domain,
                domainOwner: domainOwner,
                jfrogOidcProviderName: jfrogOidcProviderName,
                audience: audience,
                identityMappingName: identityMappingName,
                namespace: namespace,
                serviceSlug: serviceSlug,
                apiHost: apiHost,
                workloadIdentityProvider: workloadIdentityProvider,
                serviceAccount: serviceAccount
            )
        )
    }

    public func delete() async throws(GitHub.Failure) { try await self.contract.orgs.privateRegistries.delete(org: self.org, secretName: self.secretName) }
}
