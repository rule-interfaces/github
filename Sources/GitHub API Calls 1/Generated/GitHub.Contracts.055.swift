public import GitHub
import GitHub_API_Contracts_9
public import GitHub_Types
public import GitHub_Types_1

extension GitHub.Path {
    public struct Licenses: Sendable {
        package let contract: GitHubContracts.API
    }
}

extension GitHub.Path {
    public var licenses: GitHub.Path.Licenses { .init(contract: contract) }
}

extension GitHub.Path.Licenses {
    public func list(featured: Bool? = nil, perPage: Int64? = nil, page: Int64? = nil) async throws(GitHub.Failure) -> [GitHub.LicenseSimple] {
        try await self.contract.licenses.list(GitHubContracts9.Licenses.Request.ListQuery(featured: featured, perPage: perPage, page: page))
    }
}
