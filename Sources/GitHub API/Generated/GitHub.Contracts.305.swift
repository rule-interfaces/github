public import GitHub
public import GitHub_API_Calls_1
public import GitHub_API_Contracts_12
public import GitHub_Types

extension GitHub.Path {
    public struct Enablement: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
        package let securityProduct: Swift.String
        package let enablement: Swift.String
    }
}

extension GitHub.Path {
    public func enablement(_ org: Swift.String, _ securityProduct: Swift.String, _ enablement: Swift.String) -> GitHub.Path.Enablement {
        .init(contract: contract, org: org, securityProduct: securityProduct, enablement: enablement)
    }
}

extension GitHub.Path.Enablement {
    public func update(querySuite: GitHubContracts12.Orgs.Request.UpdateOrgSecurityProduct.QuerySuite? = nil) async throws(GitHub.Failure) {
        try await self.contract.orgs.update(
            org: self.org,
            securityProduct: self.securityProduct,
            enablement: self.enablement,
            GitHubContracts12.Orgs.Request.UpdateOrgSecurityProduct(querySuite: querySuite)
        )
    }
}
