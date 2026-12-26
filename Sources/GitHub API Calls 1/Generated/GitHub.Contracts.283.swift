public import Coder
public import GitHub
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_3
public import GitHub_Types
public import GitHub_Types_2
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3339
public import JSON

extension GitHub.Path.Orgs.Item {
    public struct PersonalAccessTokenRequests: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
    }
}

extension GitHub.Path.Orgs.Item {
    public var personalAccessTokenRequests: GitHub.Path.Orgs.Item.PersonalAccessTokenRequests { .init(contract: contract, org: org) }
}

extension GitHub.Path.Orgs.Item.PersonalAccessTokenRequests {
    public func list(
        perPage: Int64? = nil,
        page: Int64? = nil,
        direction: GitHubContracts3.Orgs.PersonalAccessTokenRequests.Request.ListQuery.Direction? = nil,
        owner: [Swift.String]? = nil,
        repository: Swift.String? = nil,
        permission: Swift.String? = nil,
        lastUsedBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        lastUsedAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        tokenId: [Swift.String]? = nil
    ) async throws(GitHub.Failure) -> [GitHub.OrganizationProgrammaticAccessGrantRequest] {
        try await self.contract.orgs.personalAccessTokenRequests.list(
            org: self.org,
            GitHubContracts3.Orgs.PersonalAccessTokenRequests.Request.ListQuery(
                perPage: perPage,
                page: page,
                direction: direction,
                owner: owner,
                repository: repository,
                permission: permission,
                lastUsedBefore: lastUsedBefore,
                lastUsedAfter: lastUsedAfter,
                tokenId: tokenId
            )
        ).body
    }

    public func create(
        action: GitHubContracts3.Orgs.PersonalAccessTokenRequests.Request.Create.Action,
        patRequestIds: [Int64]? = nil,
        reason: Swift.String? = nil
    ) async throws(GitHub.Failure) -> JSON {
        try await self.contract.orgs.personalAccessTokenRequests.create(
            org: self.org,
            GitHubContracts3.Orgs.PersonalAccessTokenRequests.Request.Create(action: action, patRequestIds: patRequestIds, reason: reason)
        )
    }

    public func listReply(
        perPage: Int64? = nil,
        page: Int64? = nil,
        direction: GitHubContracts3.Orgs.PersonalAccessTokenRequests.Request.ListQuery.Direction? = nil,
        owner: [Swift.String]? = nil,
        repository: Swift.String? = nil,
        permission: Swift.String? = nil,
        lastUsedBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        lastUsedAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        tokenId: [Swift.String]? = nil
    ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts3.Orgs.PersonalAccessTokenRequests.Reply.ListHeaders, [GitHub.OrganizationProgrammaticAccessGrantRequest]> {
        try await self.contract.orgs.personalAccessTokenRequests.list(
            org: self.org,
            GitHubContracts3.Orgs.PersonalAccessTokenRequests.Request.ListQuery(
                perPage: perPage,
                page: page,
                direction: direction,
                owner: owner,
                repository: repository,
                permission: permission,
                lastUsedBefore: lastUsedBefore,
                lastUsedAfter: lastUsedAfter,
                tokenId: tokenId
            )
        )
    }
}
