public import GitHub
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_3
public import GitHub_Types
public import GitHub_Types_1
public import GitHub_Types_2
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path.Orgs.Item.Properties {
    public struct Values: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
    }
}

extension GitHub.Path.Orgs.Item.Properties {
    public var values: GitHub.Path.Orgs.Item.Properties.Values { .init(contract: contract, org: org) }
}

extension GitHub.Path.Orgs.Item.Properties.Values {
    public func list(perPage: Int64? = nil, page: Int64? = nil, repositoryQuery: Swift.String? = nil) async throws(GitHub.Failure) -> [GitHub.OrgRepoCustomPropertyValues] {
        try await self.contract.orgs.properties.values.list(
            org: self.org,
            GitHubContracts3.Orgs.Properties.Values.Request.ListQuery(perPage: perPage, page: page, repositoryQuery: repositoryQuery)
        ).body
    }

    public func update(repositoryNames: [Swift.String], properties: [GitHub.CustomPropertyValue]) async throws(GitHub.Failure) {
        try await self.contract.orgs.properties.values.update(org: self.org, GitHubContracts3.Orgs.Properties.Values.Request.Update(repositoryNames: repositoryNames, properties: properties))
    }

    public func listReply(
        perPage: Int64? = nil,
        page: Int64? = nil,
        repositoryQuery: Swift.String? = nil
    ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts3.Orgs.Properties.Values.Reply.ListHeaders, [GitHub.OrgRepoCustomPropertyValues]> {
        try await self.contract.orgs.properties.values.list(org: self.org, GitHubContracts3.Orgs.Properties.Values.Request.ListQuery(perPage: perPage, page: page, repositoryQuery: repositoryQuery))
    }
}
