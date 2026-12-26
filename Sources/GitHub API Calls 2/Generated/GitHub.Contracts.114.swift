public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_4
public import GitHub_Types
public import GitHub_Types_2
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path.Repos.Item {
    public struct Activity: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
    }
}

extension GitHub.Path.Repos.Item {
    public var activity: GitHub.Path.Repos.Item.Activity { .init(contract: contract, owner: owner, repo: repo) }
}

extension GitHub.Path.Repos.Item.Activity {
    public func list(
        direction: GitHubContracts4.Repos.Activity.Request.ListQuery.Direction? = nil,
        perPage: Int64? = nil,
        before: Swift.String? = nil,
        after: Swift.String? = nil,
        ref: Swift.String? = nil,
        actor: Swift.String? = nil,
        timePeriod: GitHubContracts4.Repos.Activity.Request.ListQuery.TimePeriod? = nil,
        activityType: GitHubContracts4.Repos.Activity.Request.ListQuery.ActivityType? = nil
    ) async throws(GitHub.Failure) -> [GitHub.Activity] {
        try await self.contract.repos.activity.list(
            owner: self.owner,
            repo: self.repo,
            GitHubContracts4.Repos.Activity.Request.ListQuery(
                direction: direction,
                perPage: perPage,
                before: before,
                after: after,
                ref: ref,
                actor: actor,
                timePeriod: timePeriod,
                activityType: activityType
            )
        ).body
    }

    public func listReply(
        direction: GitHubContracts4.Repos.Activity.Request.ListQuery.Direction? = nil,
        perPage: Int64? = nil,
        before: Swift.String? = nil,
        after: Swift.String? = nil,
        ref: Swift.String? = nil,
        actor: Swift.String? = nil,
        timePeriod: GitHubContracts4.Repos.Activity.Request.ListQuery.TimePeriod? = nil,
        activityType: GitHubContracts4.Repos.Activity.Request.ListQuery.ActivityType? = nil
    ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts4.Repos.Activity.Reply.ListHeaders, [GitHub.Activity]> {
        try await self.contract.repos.activity.list(
            owner: self.owner,
            repo: self.repo,
            GitHubContracts4.Repos.Activity.Request.ListQuery(
                direction: direction,
                perPage: perPage,
                before: before,
                after: after,
                ref: ref,
                actor: actor,
                timePeriod: timePeriod,
                activityType: activityType
            )
        )
    }
}
