public import Coder
public import GitHub
public import GitHub_API_Contracts_1
import GitHub_API_Contracts_12
public import GitHub_Types
public import IETF_RFC_3339
public import IETF_RFC_3986

extension GitHub.Path.Orgs.Item {
    public struct Campaign: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
        package let campaignNumber: Int64
    }
}

extension GitHub.Path.Orgs.Item {
    public func campaign(_ campaignNumber: Int64) -> GitHub.Path.Orgs.Item.Campaign { .init(contract: contract, org: org, campaignNumber: campaignNumber) }
}

extension GitHub.Path.Orgs.Item.Campaign {
    public func get() async throws(GitHub.Failure) -> GitHub.CampaignSummary { try await self.contract.orgs.campaigns.get(org: self.org, campaignNumber: self.campaignNumber) }

    public func update(
        name: Swift.String? = nil,
        description: Swift.String? = nil,
        managers: [Swift.String]? = nil,
        teamManagers: [Swift.String]? = nil,
        endsAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        contactLink: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        state: GitHubContracts1.Orgs.Campaigns.Request.Update.State? = nil
    ) async throws(GitHub.Failure) -> GitHub.CampaignSummary {
        try await self.contract.orgs.campaigns.update(
            org: self.org,
            campaignNumber: self.campaignNumber,
            GitHubContracts1.Orgs.Campaigns.Request.Update(name: name, description: description, managers: managers, teamManagers: teamManagers, endsAt: endsAt, contactLink: contactLink, state: state)
        )
    }

    public func delete() async throws(GitHub.Failure) { try await self.contract.orgs.campaigns.delete(org: self.org, campaignNumber: self.campaignNumber) }
}
