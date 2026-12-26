public import GitHub
public import GitHub_API_Calls_1
public import GitHub_API_Contracts_12
public import GitHub_Types
public import GitHub_Types_1
public import GitHub_Types_2
public import HTTP
public import HTTP_Router_Reply
public import JSON

extension GitHub.Path.Repos {
    public struct Item: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
    }
}

extension GitHub.Path.Repos {
    public func callAsFunction(_ owner: Swift.String, _ repo: Swift.String) -> GitHub.Path.Repos.Item { .init(contract: contract, owner: owner, repo: repo) }
}

extension GitHub.Path.Repos.Item {
    public func get() async throws(GitHub.Failure) -> GitHub.FullRepository { try await self.contract.repos.get(owner: self.owner, repo: self.repo) }

    public func update(
        name: Swift.String? = nil,
        description: Swift.String? = nil,
        homepage: Swift.String? = nil,
        private: Bool? = nil,
        visibility: GitHubContracts12.Repos.Request.Update.Visibility? = nil,
        securityAndAnalysis: GitHubContracts12.Repos.Request.Update.SecurityAndAnalysis? = nil,
        hasIssues: Bool? = nil,
        hasProjects: Bool? = nil,
        hasWiki: Bool? = nil,
        hasPullRequests: Bool? = nil,
        pullRequestCreationPolicy: GitHubContracts12.Repos.Request.Update.PullRequestCreationPolicy? = nil,
        isTemplate: Bool? = nil,
        defaultBranch: Swift.String? = nil,
        allowSquashMerge: Bool? = nil,
        allowMergeCommit: Bool? = nil,
        allowRebaseMerge: Bool? = nil,
        allowAutoMerge: Bool? = nil,
        deleteBranchOnMerge: Bool? = nil,
        allowUpdateBranch: Bool? = nil,
        useSquashPrTitleAsDefault: Bool? = nil,
        squashMergeCommitTitle: GitHubContracts12.Repos.Request.Update.SquashMergeCommitTitle? = nil,
        squashMergeCommitMessage: GitHubContracts12.Repos.Request.Update.SquashMergeCommitMessage? = nil,
        mergeCommitTitle: GitHubContracts12.Repos.Request.Update.MergeCommitTitle? = nil,
        mergeCommitMessage: GitHubContracts12.Repos.Request.Update.MergeCommitMessage? = nil,
        archived: Bool? = nil,
        allowForking: Bool? = nil,
        webCommitSignoffRequired: Bool? = nil
    ) async throws(GitHub.Failure) -> GitHub.FullRepository {
        try await self.contract.repos.update(
            owner: self.owner,
            repo: self.repo,
            GitHubContracts12.Repos.Request.Update(
                name: name,
                description: description,
                homepage: homepage,
                private: `private`,
                visibility: visibility,
                securityAndAnalysis: securityAndAnalysis,
                hasIssues: hasIssues,
                hasProjects: hasProjects,
                hasWiki: hasWiki,
                hasPullRequests: hasPullRequests,
                pullRequestCreationPolicy: pullRequestCreationPolicy,
                isTemplate: isTemplate,
                defaultBranch: defaultBranch,
                allowSquashMerge: allowSquashMerge,
                allowMergeCommit: allowMergeCommit,
                allowRebaseMerge: allowRebaseMerge,
                allowAutoMerge: allowAutoMerge,
                deleteBranchOnMerge: deleteBranchOnMerge,
                allowUpdateBranch: allowUpdateBranch,
                useSquashPrTitleAsDefault: useSquashPrTitleAsDefault,
                squashMergeCommitTitle: squashMergeCommitTitle,
                squashMergeCommitMessage: squashMergeCommitMessage,
                mergeCommitTitle: mergeCommitTitle,
                mergeCommitMessage: mergeCommitMessage,
                archived: archived,
                allowForking: allowForking,
                webCommitSignoffRequired: webCommitSignoffRequired
            )
        )
    }

    public func delete() async throws(GitHub.Failure) { try await self.contract.repos.delete(owner: self.owner, repo: self.repo) }

    public func dispatches(eventType: Swift.String, clientPayload: JSON? = nil) async throws(GitHub.Failure) {
        try await self.contract.repos.dispatches(owner: self.owner, repo: self.repo, GitHubContracts12.Repos.Request.Dispatches(eventType: eventType, clientPayload: clientPayload))
    }

    public func mergeUpstream(branch: Swift.String) async throws(GitHub.Failure) -> GitHub.MergedUpstream {
        try await self.contract.repos.mergeUpstream(owner: self.owner, repo: self.repo, GitHubContracts12.Repos.Request.MergeUpstream(branch: branch))
    }

    public func merges(base: Swift.String, head: Swift.String, commitMessage: Swift.String? = nil) async throws(GitHub.Failure) -> GitHub.Commit? {
        try await self.contract.repos.merges(owner: self.owner, repo: self.repo, GitHubContracts12.Repos.Request.Merges(base: base, head: head, commitMessage: commitMessage)).body
    }

    public func transfer(
        newOwner: Swift.String,
        newName: Swift.String? = nil,
        customProperties: [Swift.String: GitHubContracts12.Repos.Request.Transfer.CustomProperties]? = nil,
        teamIds: [Int64]? = nil
    ) async throws(GitHub.Failure) -> GitHub.MinimalRepository {
        try await self.contract.repos.transfer(
            owner: self.owner,
            repo: self.repo,
            GitHubContracts12.Repos.Request.Transfer(newOwner: newOwner, newName: newName, customProperties: customProperties, teamIds: teamIds)
        )
    }

    public func mergesReply(base: Swift.String, head: Swift.String, commitMessage: Swift.String? = nil) async throws(GitHub.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, GitHub.Commit?> {
        try await self.contract.repos.merges(owner: self.owner, repo: self.repo, GitHubContracts12.Repos.Request.Merges(base: base, head: head, commitMessage: commitMessage))
    }
}
