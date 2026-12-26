public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_5
public import GitHub_Types
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path.Repos.Item {
    public struct Codespaces: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
    }
}

extension GitHub.Path.Repos.Item {
    public var codespaces: GitHub.Path.Repos.Item.Codespaces { .init(contract: contract, owner: owner, repo: repo) }
}

extension GitHub.Path.Repos.Item.Codespaces {
    public func list(perPage: Int64? = nil, page: Int64? = nil) async throws(GitHub.Failure) -> GitHubContracts5.Repos.Codespaces.Reply.List {
        try await self.contract.repos.codespaces.list(owner: self.owner, repo: self.repo, GitHubContracts5.Repos.Codespaces.Request.ListQuery(perPage: perPage, page: page))
    }

    public func create(
        ref: Swift.String? = nil,
        location: Swift.String? = nil,
        geo: GitHubContracts5.Repos.Codespaces.Request.Create.Geo? = nil,
        clientIp: Swift.String? = nil,
        machine: Swift.String? = nil,
        devcontainerPath: Swift.String? = nil,
        multiRepoPermissionsOptOut: Bool? = nil,
        workingDirectory: Swift.String? = nil,
        idleTimeoutMinutes: Int64? = nil,
        displayName: Swift.String? = nil,
        retentionPeriodMinutes: Int64? = nil
    ) async throws(GitHub.Failure) -> GitHub.Codespace {
        try await self.contract.repos.codespaces.create(
            owner: self.owner,
            repo: self.repo,
            GitHubContracts5.Repos.Codespaces.Request.Create(
                ref: ref,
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

    public func createReply(
        ref: Swift.String? = nil,
        location: Swift.String? = nil,
        geo: GitHubContracts5.Repos.Codespaces.Request.Create.Geo? = nil,
        clientIp: Swift.String? = nil,
        machine: Swift.String? = nil,
        devcontainerPath: Swift.String? = nil,
        multiRepoPermissionsOptOut: Bool? = nil,
        workingDirectory: Swift.String? = nil,
        idleTimeoutMinutes: Int64? = nil,
        displayName: Swift.String? = nil,
        retentionPeriodMinutes: Int64? = nil
    ) async throws(GitHub.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, GitHub.Codespace> {
        try await self.contract.repos.codespaces.create(
            owner: self.owner,
            repo: self.repo,
            GitHubContracts5.Repos.Codespaces.Request.Create(
                ref: ref,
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
