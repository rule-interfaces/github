public import GitHub
public import GitHub_API_Contracts_1
import GitHub_API_Contracts_12
public import GitHub_Types
public import GitHub_Types_2
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path.Orgs.Item.Actions {
    public struct HostedRunner: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
        package let hostedRunnerId: Int64
    }
}

extension GitHub.Path.Orgs.Item.Actions {
    public func hostedRunner(_ hostedRunnerId: Int64) -> GitHub.Path.Orgs.Item.Actions.HostedRunner { .init(contract: contract, org: org, hostedRunnerId: hostedRunnerId) }
}

extension GitHub.Path.Orgs.Item.Actions.HostedRunner {
    public func get() async throws(GitHub.Failure) -> GitHub.ActionsHostedRunner { try await self.contract.orgs.actions.hostedRunners.get(org: self.org, hostedRunnerId: self.hostedRunnerId).body }

    public func update(
        name: Swift.String? = nil,
        runnerGroupId: Int64? = nil,
        maximumRunners: Int64? = nil,
        enableStaticIp: Bool? = nil,
        size: Swift.String? = nil,
        imageSource: GitHubContracts1.Orgs.Actions.HostedRunners.Request.Update.ImageSource? = nil,
        imageId: Swift.String? = nil,
        imageVersion: Swift.String? = nil,
        imageGen: Bool? = nil
    ) async throws(GitHub.Failure) -> GitHub.ActionsHostedRunner {
        try await self.contract.orgs.actions.hostedRunners.update(
            org: self.org,
            hostedRunnerId: self.hostedRunnerId,
            GitHubContracts1.Orgs.Actions.HostedRunners.Request.Update(
                name: name,
                runnerGroupId: runnerGroupId,
                maximumRunners: maximumRunners,
                enableStaticIp: enableStaticIp,
                size: size,
                imageSource: imageSource,
                imageId: imageId,
                imageVersion: imageVersion,
                imageGen: imageGen
            )
        )
    }

    public func delete() async throws(GitHub.Failure) -> GitHub.ActionsHostedRunner { try await self.contract.orgs.actions.hostedRunners.delete(org: self.org, hostedRunnerId: self.hostedRunnerId) }

    public func getReply() async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts1.Orgs.Actions.HostedRunners.Reply.GetHeaders, GitHub.ActionsHostedRunner> {
        try await self.contract.orgs.actions.hostedRunners.get(org: self.org, hostedRunnerId: self.hostedRunnerId)
    }
}
