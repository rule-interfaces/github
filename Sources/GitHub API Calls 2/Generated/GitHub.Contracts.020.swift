public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_3
public import GitHub_Types
public import GitHub_Types_2
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path.Orgs.Item.PatRequest {
    public struct Repositories: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
        package let patRequestId: Int64
    }
}

extension GitHub.Path.Orgs.Item.PatRequest {
    public var repositories: GitHub.Path.Orgs.Item.PatRequest.Repositories { .init(contract: contract, org: org, patRequestId: patRequestId) }
}

extension GitHub.Path.Orgs.Item.PatRequest.Repositories {
    public func list(perPage: Int64? = nil, page: Int64? = nil) async throws(GitHub.Failure) -> [GitHub.MinimalRepository] {
        try await self.contract.orgs.personalAccessTokenRequests.repositories.list(
            org: self.org,
            patRequestId: self.patRequestId,
            GitHubContracts3.Orgs.PersonalAccessTokenRequests.Repositories.Request.ListQuery(perPage: perPage, page: page)
        ).body
    }

    public func listReply(
        perPage: Int64? = nil,
        page: Int64? = nil
    ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts3.Orgs.PersonalAccessTokenRequests.Repositories.Reply.ListHeaders, [GitHub.MinimalRepository]> {
        try await self.contract.orgs.personalAccessTokenRequests.repositories.list(
            org: self.org,
            patRequestId: self.patRequestId,
            GitHubContracts3.Orgs.PersonalAccessTokenRequests.Repositories.Request.ListQuery(perPage: perPage, page: page)
        )
    }
}
