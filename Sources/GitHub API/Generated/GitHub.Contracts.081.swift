public import GitHub
public import GitHub_API_Calls_1
public import GitHub_API_Calls_2
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_7
public import GitHub_Types
public import GitHub_Types_1
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path.Repos.Item {
    public struct Pull: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
        package let pullNumber: Int64
    }
}

extension GitHub.Path.Repos.Item {
    public func pull(_ pullNumber: Int64) -> GitHub.Path.Repos.Item.Pull { .init(contract: contract, owner: owner, repo: repo, pullNumber: pullNumber) }
}

extension GitHub.Path.Repos.Item.Pull {
    public func get() async throws(GitHub.Failure) -> GitHub.PullRequest { try await self.contract.repos.pulls.get(owner: self.owner, repo: self.repo, pullNumber: self.pullNumber) }

    public func update(
        title: Swift.String? = nil,
        body: Swift.String? = nil,
        state: GitHubContracts7.Repos.Pulls.Request.Update.State? = nil,
        base: Swift.String? = nil,
        maintainerCanModify: Bool? = nil
    ) async throws(GitHub.Failure) -> GitHub.PullRequest {
        try await self.contract.repos.pulls.update(
            owner: self.owner,
            repo: self.repo,
            pullNumber: self.pullNumber,
            GitHubContracts7.Repos.Pulls.Request.Update(title: title, body: body, state: state, base: base, maintainerCanModify: maintainerCanModify)
        )
    }

    public func codespaces(
        location: Swift.String? = nil,
        geo: GitHubContracts7.Repos.Pulls.Request.Codespaces.Geo? = nil,
        clientIp: Swift.String? = nil,
        machine: Swift.String? = nil,
        devcontainerPath: Swift.String? = nil,
        multiRepoPermissionsOptOut: Bool? = nil,
        workingDirectory: Swift.String? = nil,
        idleTimeoutMinutes: Int64? = nil,
        displayName: Swift.String? = nil,
        retentionPeriodMinutes: Int64? = nil
    ) async throws(GitHub.Failure) -> GitHub.Codespace {
        try await self.contract.repos.pulls.codespaces(
            owner: self.owner,
            repo: self.repo,
            pullNumber: self.pullNumber,
            GitHubContracts7.Repos.Pulls.Request.Codespaces(
                location: location,
                geo: geo,
                clientIp: clientIp,
                machine: machine,
                devcontainerPath: devcontainerPath,
                multiRepoPermissionsOptOut: multiRepoPermissionsOptOut,
                workingDirectory: workingDirectory,
                idleTimeoutMinutes: idleTimeoutMinutes,
                displayName: displayName,
                retentionPeriodMinutes: retentionPeriodMinutes
            )
        ).body
    }

    public func copilotCodeReview(reviewEffort: Swift.String? = nil) async throws(GitHub.Failure) -> GitHub.CopilotCodeReviewRequest {
        try await self.contract.repos.pulls.copilotCodeReview(
            owner: self.owner,
            repo: self.repo,
            pullNumber: self.pullNumber,
            GitHubContracts7.Repos.Pulls.Request.CopilotCodeReview(reviewEffort: reviewEffort)
        )
    }

    public func codespacesReply(
        location: Swift.String? = nil,
        geo: GitHubContracts7.Repos.Pulls.Request.Codespaces.Geo? = nil,
        clientIp: Swift.String? = nil,
        machine: Swift.String? = nil,
        devcontainerPath: Swift.String? = nil,
        multiRepoPermissionsOptOut: Bool? = nil,
        workingDirectory: Swift.String? = nil,
        idleTimeoutMinutes: Int64? = nil,
        displayName: Swift.String? = nil,
        retentionPeriodMinutes: Int64? = nil
    ) async throws(GitHub.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, GitHub.Codespace> {
        try await self.contract.repos.pulls.codespaces(
            owner: self.owner,
            repo: self.repo,
            pullNumber: self.pullNumber,
            GitHubContracts7.Repos.Pulls.Request.Codespaces(
                location: location,
                geo: geo,
                clientIp: clientIp,
                machine: machine,
                devcontainerPath: devcontainerPath,
                multiRepoPermissionsOptOut: multiRepoPermissionsOptOut,
                workingDirectory: workingDirectory,
                idleTimeoutMinutes: idleTimeoutMinutes,
                displayName: displayName,
                retentionPeriodMinutes: retentionPeriodMinutes
            )
        )
    }
}
