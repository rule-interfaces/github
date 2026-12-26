public import GitHub
public import GitHub_API_Contracts_1
import GitHub_API_Contracts_12
public import GitHub_Types
public import GitHub_Types_2
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path.Orgs.Item.Actions {
    public struct HostedRunners: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
    }
}

extension GitHub.Path.Orgs.Item.Actions {
    public var hostedRunners: GitHub.Path.Orgs.Item.Actions.HostedRunners { .init(contract: contract, org: org) }
}

extension GitHub.Path.Orgs.Item.Actions.HostedRunners {
    public func list(perPage: Int64? = nil, page: Int64? = nil) async throws(GitHub.Failure) -> GitHubContracts1.Orgs.Actions.HostedRunners.Reply.List {
        try await self.contract.orgs.actions.hostedRunners.list(org: self.org, GitHubContracts1.Orgs.Actions.HostedRunners.Request.ListQuery(perPage: perPage, page: page)).body
    }

    public func create(
        name: Swift.String,
        image: GitHubContracts1.Orgs.Actions.HostedRunners.Request.Create.Image,
        size: Swift.String,
        runnerGroupId: Int64,
        maximumRunners: Int64? = nil,
        enableStaticIp: Bool? = nil,
        imageGen: Bool? = nil
    ) async throws(GitHub.Failure) -> GitHub.ActionsHostedRunner {
        try await self.contract.orgs.actions.hostedRunners.create(
            org: self.org,
            GitHubContracts1.Orgs.Actions.HostedRunners.Request.Create(
                name: name,
                image: image,
                size: size,
                runnerGroupId: runnerGroupId,
                maximumRunners: maximumRunners,
                enableStaticIp: enableStaticIp,
                imageGen: imageGen
            )
        )
    }

    public func listReply(
        perPage: Int64? = nil,
        page: Int64? = nil
    ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts1.Orgs.Actions.HostedRunners.Reply.ListHeaders, GitHubContracts1.Orgs.Actions.HostedRunners.Reply.List> {
        try await self.contract.orgs.actions.hostedRunners.list(org: self.org, GitHubContracts1.Orgs.Actions.HostedRunners.Request.ListQuery(perPage: perPage, page: page))
    }
}
