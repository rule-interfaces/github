public import GitHub
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_3
public import GitHub_Types
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path.Orgs.Item.SecretScanning {
    public struct Alerts: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
    }
}

extension GitHub.Path.Orgs.Item.SecretScanning {
    public var alerts: GitHub.Path.Orgs.Item.SecretScanning.Alerts { .init(contract: contract, org: org) }
}

extension GitHub.Path.Orgs.Item.SecretScanning.Alerts {
    public func list(
        state: GitHubContracts3.Orgs.SecretScanning.Alerts.Request.ListQuery.State? = nil,
        secretType: Swift.String? = nil,
        excludeSecretTypes: Swift.String? = nil,
        excludeProviders: Swift.String? = nil,
        providers: Swift.String? = nil,
        resolution: Swift.String? = nil,
        assignee: Swift.String? = nil,
        sort: GitHubContracts3.Orgs.SecretScanning.Alerts.Request.ListQuery.Sort? = nil,
        direction: GitHubContracts3.Orgs.SecretScanning.Alerts.Request.ListQuery.Direction? = nil,
        page: Int64? = nil,
        perPage: Int64? = nil,
        before: Swift.String? = nil,
        after: Swift.String? = nil,
        validity: Swift.String? = nil,
        isPubliclyLeaked: Bool? = nil,
        isMultiRepo: Bool? = nil,
        hideSecret: Bool? = nil,
        isBypassed: Bool? = nil,
        includedMetadata: Swift.String? = nil,
        ownerEmailHash: Swift.String? = nil
    ) async throws(GitHub.Failure) -> [GitHub.OrganizationSecretScanningAlert] {
        try await self.contract.orgs.secretScanning.alerts.list(
            org: self.org,
            GitHubContracts3.Orgs.SecretScanning.Alerts.Request.ListQuery(
                state: state,
                secretType: secretType,
                excludeSecretTypes: excludeSecretTypes,
                excludeProviders: excludeProviders,
                providers: providers,
                resolution: resolution,
                assignee: assignee,
                sort: sort,
                direction: direction,
                page: page,
                perPage: perPage,
                before: before,
                after: after,
                validity: validity,
                isPubliclyLeaked: isPubliclyLeaked,
                isMultiRepo: isMultiRepo,
                hideSecret: hideSecret,
                isBypassed: isBypassed,
                includedMetadata: includedMetadata,
                ownerEmailHash: ownerEmailHash
            )
        ).body
    }

    public func listReply(
        state: GitHubContracts3.Orgs.SecretScanning.Alerts.Request.ListQuery.State? = nil,
        secretType: Swift.String? = nil,
        excludeSecretTypes: Swift.String? = nil,
        excludeProviders: Swift.String? = nil,
        providers: Swift.String? = nil,
        resolution: Swift.String? = nil,
        assignee: Swift.String? = nil,
        sort: GitHubContracts3.Orgs.SecretScanning.Alerts.Request.ListQuery.Sort? = nil,
        direction: GitHubContracts3.Orgs.SecretScanning.Alerts.Request.ListQuery.Direction? = nil,
        page: Int64? = nil,
        perPage: Int64? = nil,
        before: Swift.String? = nil,
        after: Swift.String? = nil,
        validity: Swift.String? = nil,
        isPubliclyLeaked: Bool? = nil,
        isMultiRepo: Bool? = nil,
        hideSecret: Bool? = nil,
        isBypassed: Bool? = nil,
        includedMetadata: Swift.String? = nil,
        ownerEmailHash: Swift.String? = nil
    ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts3.Orgs.SecretScanning.Alerts.Reply.ListHeaders, [GitHub.OrganizationSecretScanningAlert]> {
        try await self.contract.orgs.secretScanning.alerts.list(
            org: self.org,
            GitHubContracts3.Orgs.SecretScanning.Alerts.Request.ListQuery(
                state: state,
                secretType: secretType,
                excludeSecretTypes: excludeSecretTypes,
                excludeProviders: excludeProviders,
                providers: providers,
                resolution: resolution,
                assignee: assignee,
                sort: sort,
                direction: direction,
                page: page,
                perPage: perPage,
                before: before,
                after: after,
                validity: validity,
                isPubliclyLeaked: isPubliclyLeaked,
                isMultiRepo: isMultiRepo,
                hideSecret: hideSecret,
                isBypassed: isBypassed,
                includedMetadata: includedMetadata,
                ownerEmailHash: ownerEmailHash
            )
        )
    }
}
