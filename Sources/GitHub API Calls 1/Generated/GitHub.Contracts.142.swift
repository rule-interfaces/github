public import GitHub
public import GitHub_API_Contracts_1
import GitHub_API_Contracts_12
public import GitHub_Types
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path.Orgs.Item.Actions.RunnerGroup {
    public struct Runners: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
        package let runnerGroupId: Int64
    }
}

extension GitHub.Path.Orgs.Item.Actions.RunnerGroup {
    public var runners: GitHub.Path.Orgs.Item.Actions.RunnerGroup.Runners { .init(contract: contract, org: org, runnerGroupId: runnerGroupId) }
}

extension GitHub.Path.Orgs.Item.Actions.RunnerGroup.Runners {
    public func list(perPage: Int64? = nil, page: Int64? = nil) async throws(GitHub.Failure) -> GitHubContracts1.Orgs.Actions.RunnerGroups.Runners.Reply.List {
        try await self.contract.orgs.actions.runnerGroups.runners.list(
            org: self.org,
            runnerGroupId: self.runnerGroupId,
            GitHubContracts1.Orgs.Actions.RunnerGroups.Runners.Request.ListQuery(perPage: perPage, page: page)
        ).body
    }

    public func replace(runners: [Int64]) async throws(GitHub.Failure) {
        try await self.contract.orgs.actions.runnerGroups.runners.replace(
            org: self.org,
            runnerGroupId: self.runnerGroupId,
            GitHubContracts1.Orgs.Actions.RunnerGroups.Runners.Request.ReplaceOrgRunnerGroupIdRequest(runners: runners)
        )
    }

    public func listReply(
        perPage: Int64? = nil,
        page: Int64? = nil
    ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts1.Orgs.Actions.RunnerGroups.Runners.Reply.ListHeaders, GitHubContracts1.Orgs.Actions.RunnerGroups.Runners.Reply.List> {
        try await self.contract.orgs.actions.runnerGroups.runners.list(
            org: self.org,
            runnerGroupId: self.runnerGroupId,
            GitHubContracts1.Orgs.Actions.RunnerGroups.Runners.Request.ListQuery(perPage: perPage, page: page)
        )
    }
}
