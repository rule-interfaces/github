public import GitHub
public import GitHub_API_Calls_1
public import GitHub_API_Calls_2
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_7
public import GitHub_Types
public import GitHub_Types_1
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path.Repos.Item.Pull {
    public struct Identifier: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
        package let pullNumber: Int64
        package let identifier: Swift.String
    }
}

extension GitHub.Path.Repos.Item.Pull {
    public func identifier(_ identifier: Swift.String) -> GitHub.Path.Repos.Item.Pull.Identifier {
        .init(contract: contract, owner: owner, repo: repo, pullNumber: pullNumber, identifier: identifier)
    }
}

extension GitHub.Path.Repos.Item.Pull.Identifier {
    public func get(page: Int64? = nil, perPage: Int64? = nil) async throws(GitHub.Failure) -> GitHubContracts7.Repos.Pulls.Artifacts.Reply.Get {
        try await self.contract.repos.pulls.artifacts.get(
            owner: self.owner,
            repo: self.repo,
            pullNumber: self.pullNumber,
            identifier: self.identifier,
            GitHubContracts7.Repos.Pulls.Artifacts.Request.GetQuery(page: page, perPage: perPage)
        )
    }

    public func replace(
        body: Swift.String,
        type: GitHubContracts7.Repos.Pulls.Artifacts.Request.Replace.TypeValue? = nil,
        commitOid: Swift.String? = nil
    ) async throws(GitHub.Failure) -> GitHub.PullRequestArtifact {
        try await self.contract.repos.pulls.artifacts.replace(
            owner: self.owner,
            repo: self.repo,
            pullNumber: self.pullNumber,
            identifier: self.identifier,
            GitHubContracts7.Repos.Pulls.Artifacts.Request.Replace(body: body, type: type, commitOid: commitOid)
        ).body
    }

    public func update(body: Swift.String? = nil, commitOid: Swift.String? = nil) async throws(GitHub.Failure) -> GitHub.PullRequestArtifact {
        try await self.contract.repos.pulls.artifacts.update(
            owner: self.owner,
            repo: self.repo,
            pullNumber: self.pullNumber,
            identifier: self.identifier,
            GitHubContracts7.Repos.Pulls.Artifacts.Request.Update(body: body, commitOid: commitOid)
        )
    }

    public func delete() async throws(GitHub.Failure) {
        try await self.contract.repos.pulls.artifacts.delete(owner: self.owner, repo: self.repo, pullNumber: self.pullNumber, identifier: self.identifier)
    }

    public func replaceReply(
        body: Swift.String,
        type: GitHubContracts7.Repos.Pulls.Artifacts.Request.Replace.TypeValue? = nil,
        commitOid: Swift.String? = nil
    ) async throws(GitHub.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, GitHub.PullRequestArtifact> {
        try await self.contract.repos.pulls.artifacts.replace(
            owner: self.owner,
            repo: self.repo,
            pullNumber: self.pullNumber,
            identifier: self.identifier,
            GitHubContracts7.Repos.Pulls.Artifacts.Request.Replace(body: body, type: type, commitOid: commitOid)
        )
    }
}
