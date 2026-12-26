public import GitHub
public import GitHub_API_Contracts_12
public import GitHub_Types
public import GitHub_Types_1
public import JSON

extension GitHub.Path.Orgs {
    public struct Item: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
    }
}

extension GitHub.Path.Orgs {
    public func callAsFunction(_ org: Swift.String) -> GitHub.Path.Orgs.Item { .init(contract: contract, org: org) }
}

extension GitHub.Path.Orgs.Item {
    public func get() async throws(GitHub.Failure) -> GitHub.OrganizationFull { try await self.contract.orgs.get(org: self.org) }

    public func update(
        billingEmail: Swift.String? = nil,
        company: Swift.String? = nil,
        email: Swift.String? = nil,
        twitterUsername: Swift.String? = nil,
        location: Swift.String? = nil,
        name: Swift.String? = nil,
        description: Swift.String? = nil,
        hasOrganizationProjects: Bool? = nil,
        hasRepositoryProjects: Bool? = nil,
        defaultRepositoryPermission: GitHubContracts12.Orgs.Request.UpdateOrgRequest.DefaultRepositoryPermission? = nil,
        membersCanCreateRepositories: Bool? = nil,
        membersCanCreateInternalRepositories: Bool? = nil,
        membersCanCreatePrivateRepositories: Bool? = nil,
        membersCanCreatePublicRepositories: Bool? = nil,
        membersAllowedRepositoryCreationType: GitHubContracts12.Orgs.Request.UpdateOrgRequest.MembersAllowedRepositoryCreationType? = nil,
        membersCanCreatePages: Bool? = nil,
        membersCanCreatePublicPages: Bool? = nil,
        membersCanCreatePrivatePages: Bool? = nil,
        membersCanForkPrivateRepositories: Bool? = nil,
        webCommitSignoffRequired: Bool? = nil,
        blog: Swift.String? = nil,
        advancedSecurityEnabledForNewRepositories: Bool? = nil,
        dependabotAlertsEnabledForNewRepositories: Bool? = nil,
        dependabotSecurityUpdatesEnabledForNewRepositories: Bool? = nil,
        dependencyGraphEnabledForNewRepositories: Bool? = nil,
        secretScanningEnabledForNewRepositories: Bool? = nil,
        secretScanningPushProtectionEnabledForNewRepositories: Bool? = nil,
        secretScanningPushProtectionCustomLinkEnabled: Bool? = nil,
        secretScanningPushProtectionCustomLink: Swift.String? = nil,
        deployKeysEnabledForRepositories: Bool? = nil
    ) async throws(GitHub.Failure) -> GitHub.OrganizationFull {
        try await self.contract.orgs.update(
            org: self.org,
            GitHubContracts12.Orgs.Request.UpdateOrgRequest(
                billingEmail: billingEmail,
                company: company,
                email: email,
                twitterUsername: twitterUsername,
                location: location,
                name: name,
                description: description,
                hasOrganizationProjects: hasOrganizationProjects,
                hasRepositoryProjects: hasRepositoryProjects,
                defaultRepositoryPermission: defaultRepositoryPermission,
                membersCanCreateRepositories: membersCanCreateRepositories,
                membersCanCreateInternalRepositories: membersCanCreateInternalRepositories,
                membersCanCreatePrivateRepositories: membersCanCreatePrivateRepositories,
                membersCanCreatePublicRepositories: membersCanCreatePublicRepositories,
                membersAllowedRepositoryCreationType: membersAllowedRepositoryCreationType,
                membersCanCreatePages: membersCanCreatePages,
                membersCanCreatePublicPages: membersCanCreatePublicPages,
                membersCanCreatePrivatePages: membersCanCreatePrivatePages,
                membersCanForkPrivateRepositories: membersCanForkPrivateRepositories,
                webCommitSignoffRequired: webCommitSignoffRequired,
                blog: blog,
                advancedSecurityEnabledForNewRepositories: advancedSecurityEnabledForNewRepositories,
                dependabotAlertsEnabledForNewRepositories: dependabotAlertsEnabledForNewRepositories,
                dependabotSecurityUpdatesEnabledForNewRepositories: dependabotSecurityUpdatesEnabledForNewRepositories,
                dependencyGraphEnabledForNewRepositories: dependencyGraphEnabledForNewRepositories,
                secretScanningEnabledForNewRepositories: secretScanningEnabledForNewRepositories,
                secretScanningPushProtectionEnabledForNewRepositories: secretScanningPushProtectionEnabledForNewRepositories,
                secretScanningPushProtectionCustomLinkEnabled: secretScanningPushProtectionCustomLinkEnabled,
                secretScanningPushProtectionCustomLink: secretScanningPushProtectionCustomLink,
                deployKeysEnabledForRepositories: deployKeysEnabledForRepositories
            )
        )
    }

    public func delete() async throws(GitHub.Failure) -> JSON { try await self.contract.orgs.delete(org: self.org) }
}
