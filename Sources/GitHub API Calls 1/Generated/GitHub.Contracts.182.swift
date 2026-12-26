public import Coder
public import GitHub
public import GitHub_API_Contracts_1
import GitHub_API_Contracts_12
public import GitHub_Types
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3339
public import IETF_RFC_3986

extension GitHub.Path.Orgs.Item {
    public struct Campaigns: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
    }
}

extension GitHub.Path.Orgs.Item {
    public var campaigns: GitHub.Path.Orgs.Item.Campaigns { .init(contract: contract, org: org) }
}

extension GitHub.Path.Orgs.Item.Campaigns {
    public func list(
        page: Int64? = nil,
        perPage: Int64? = nil,
        direction: GitHubContracts1.Orgs.Campaigns.Request.ListQuery.Direction? = nil,
        state: GitHubContracts1.Orgs.Campaigns.Request.ListQuery.State? = nil,
        sort: GitHubContracts1.Orgs.Campaigns.Request.ListQuery.Sort? = nil
    ) async throws(GitHub.Failure) -> [GitHub.CampaignSummary] {
        try await self.contract.orgs.campaigns.list(org: self.org, GitHubContracts1.Orgs.Campaigns.Request.ListQuery(page: page, perPage: perPage, direction: direction, state: state, sort: sort)).body
    }

    public func create(
        name: Swift.String,
        description: Swift.String,
        endsAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
        managers: [Swift.String]? = nil,
        teamManagers: [Swift.String]? = nil,
        contactLink: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        codeScanningAlerts: [GitHubContracts1.Orgs.Campaigns.Request.Create.CodeScanningAlerts]? = nil,
        generateIssues: Bool? = nil
    ) async throws(GitHub.Failure) -> GitHub.CampaignSummary {
        try await self.contract.orgs.campaigns.create(
            org: self.org,
            GitHubContracts1.Orgs.Campaigns.Request.Create(
                name: name,
                description: description,
                endsAt: endsAt,
                managers: managers,
                teamManagers: teamManagers,
                contactLink: contactLink,
                codeScanningAlerts: codeScanningAlerts,
                generateIssues: generateIssues
            )
        )
    }

    public func listReply(
        page: Int64? = nil,
        perPage: Int64? = nil,
        direction: GitHubContracts1.Orgs.Campaigns.Request.ListQuery.Direction? = nil,
        state: GitHubContracts1.Orgs.Campaigns.Request.ListQuery.State? = nil,
        sort: GitHubContracts1.Orgs.Campaigns.Request.ListQuery.Sort? = nil
    ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts1.Orgs.Campaigns.Reply.ListHeaders, [GitHub.CampaignSummary]> {
        try await self.contract.orgs.campaigns.list(org: self.org, GitHubContracts1.Orgs.Campaigns.Request.ListQuery(page: page, perPage: perPage, direction: direction, state: state, sort: sort))
    }
}
