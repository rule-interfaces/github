public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_7
public import GitHub_Types

extension GitHub.Path.Repos.Item.SecretScanning {
    public struct Alerts: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
    }
}

extension GitHub.Path.Repos.Item.SecretScanning {
    public var alerts: GitHub.Path.Repos.Item.SecretScanning.Alerts { .init(contract: contract, owner: owner, repo: repo) }
}

extension GitHub.Path.Repos.Item.SecretScanning.Alerts {
    public func list(
        state: GitHubContracts7.Repos.SecretScanning.Alerts.Request.ListQuery.State? = nil,
        secretType: Swift.String? = nil,
        excludeSecretTypes: Swift.String? = nil,
        excludeProviders: Swift.String? = nil,
        providers: Swift.String? = nil,
        resolution: Swift.String? = nil,
        assignee: Swift.String? = nil,
        sort: GitHubContracts7.Repos.SecretScanning.Alerts.Request.ListQuery.Sort? = nil,
        direction: GitHubContracts7.Repos.SecretScanning.Alerts.Request.ListQuery.Direction? = nil,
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
    ) async throws(GitHub.Failure) -> [GitHub.SecretScanningAlert] {
        try await self.contract.repos.secretScanning.alerts.list(
            owner: self.owner,
            repo: self.repo,
            GitHubContracts7.Repos.SecretScanning.Alerts.Request.ListQuery(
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
