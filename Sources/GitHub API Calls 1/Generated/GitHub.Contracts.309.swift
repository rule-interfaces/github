public import GitHub
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_3
public import GitHub_Types

extension GitHub.Path.Orgs.Item {
    public struct SecurityAdvisories: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
    }
}

extension GitHub.Path.Orgs.Item {
    public var securityAdvisories: GitHub.Path.Orgs.Item.SecurityAdvisories { .init(contract: contract, org: org) }
}

extension GitHub.Path.Orgs.Item.SecurityAdvisories {
    public func list(
        direction: GitHubContracts3.Orgs.SecurityAdvisories.Request.ListQuery.Direction? = nil,
        sort: GitHubContracts3.Orgs.SecurityAdvisories.Request.ListQuery.Sort? = nil,
        before: Swift.String? = nil,
        after: Swift.String? = nil,
        perPage: Int64? = nil,
        state: GitHubContracts3.Orgs.SecurityAdvisories.Request.ListQuery.State? = nil
    ) async throws(GitHub.Failure) -> [GitHub.RepositoryAdvisory] {
        try await self.contract.orgs.securityAdvisories.list(
            org: self.org,
            GitHubContracts3.Orgs.SecurityAdvisories.Request.ListQuery(direction: direction, sort: sort, before: before, after: after, perPage: perPage, state: state)
        )
    }
}
