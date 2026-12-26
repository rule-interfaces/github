public import GitHub
public import GitHub_API_Contracts_7
public import GitHub_Types
public import GitHub_Types_2

extension GitHub.Path {
    public struct Advisories: Sendable {
        package let contract: GitHubContracts.API
    }
}

extension GitHub.Path {
    public var advisories: GitHub.Path.Advisories { .init(contract: contract) }
}

extension GitHub.Path.Advisories {
    public func list(
        ghsaId: Swift.String? = nil,
        type: GitHubContracts7.Advisories.Request.ListQuery.TypeValue? = nil,
        cveId: Swift.String? = nil,
        ecosystem: GitHubContracts7.Advisories.Request.ListQuery.Ecosystem? = nil,
        severity: GitHubContracts7.Advisories.Request.ListQuery.Severity? = nil,
        cwes: GitHubContracts7.Advisories.Request.ListQuery.Cwes? = nil,
        isWithdrawn: Bool? = nil,
        affects: GitHubContracts7.Advisories.Request.ListQuery.Affects? = nil,
        published: Swift.String? = nil,
        updated: Swift.String? = nil,
        modified: Swift.String? = nil,
        epssPercentage: Swift.String? = nil,
        epssPercentile: Swift.String? = nil,
        before: Swift.String? = nil,
        after: Swift.String? = nil,
        direction: GitHubContracts7.Advisories.Request.ListQuery.Direction? = nil,
        perPage: Int64? = nil,
        sort: GitHubContracts7.Advisories.Request.ListQuery.Sort? = nil
    ) async throws(GitHub.Failure) -> [GitHub.GlobalAdvisory] {
        try await self.contract.advisories.list(
            GitHubContracts7.Advisories.Request.ListQuery(
                ghsaId: ghsaId,
                type: type,
                cveId: cveId,
                ecosystem: ecosystem,
                severity: severity,
                cwes: cwes,
                isWithdrawn: isWithdrawn,
                affects: affects,
                published: published,
                updated: updated,
                modified: modified,
                epssPercentage: epssPercentage,
                epssPercentile: epssPercentile,
                before: before,
                after: after,
                direction: direction,
                perPage: perPage,
                sort: sort
            )
        )
    }
}
