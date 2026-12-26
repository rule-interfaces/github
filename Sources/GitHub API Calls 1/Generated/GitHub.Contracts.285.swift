public import Coder
public import GitHub
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_3
public import GitHub_Types
public import GitHub_Types_1
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3986

extension GitHub.Path.Orgs.Item {
    public struct PrivateRegistries: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
    }
}

extension GitHub.Path.Orgs.Item {
    public var privateRegistries: GitHub.Path.Orgs.Item.PrivateRegistries { .init(contract: contract, org: org) }
}

extension GitHub.Path.Orgs.Item.PrivateRegistries {
    public func list(perPage: Int64? = nil, page: Int64? = nil) async throws(GitHub.Failure) -> GitHubContracts3.Orgs.PrivateRegistries.Reply.List {
        try await self.contract.orgs.privateRegistries.list(org: self.org, GitHubContracts3.Orgs.PrivateRegistries.Request.ListQuery(perPage: perPage, page: page)).body
    }

    public func create(
        registryType: GitHubContracts3.Orgs.PrivateRegistries.Request.Create.RegistryType,
        url: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
        visibility: GitHubContracts3.Orgs.PrivateRegistries.Request.Create.Visibility,
        username: Swift.String? = nil,
        replacesBase: Bool? = nil,
        encryptedValue: Swift.String? = nil,
        keyId: Swift.String? = nil,
        selectedRepositoryIds: [Int64]? = nil,
        authType: GitHubContracts3.Orgs.PrivateRegistries.Request.Create.AuthType? = nil,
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
    ) async throws(GitHub.Failure) -> GitHub.OrgPrivateRegistryConfigurationWithSelectedRepositories {
        try await self.contract.orgs.privateRegistries.create(
            org: self.org,
            GitHubContracts3.Orgs.PrivateRegistries.Request.Create(
                registryType: registryType,
                url: url,
                visibility: visibility,
                username: username,
                replacesBase: replacesBase,
                encryptedValue: encryptedValue,
                keyId: keyId,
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

    public func listReply(
        perPage: Int64? = nil,
        page: Int64? = nil
    ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts3.Orgs.PrivateRegistries.Reply.ListHeaders, GitHubContracts3.Orgs.PrivateRegistries.Reply.List> {
        try await self.contract.orgs.privateRegistries.list(org: self.org, GitHubContracts3.Orgs.PrivateRegistries.Request.ListQuery(perPage: perPage, page: page))
    }
}
