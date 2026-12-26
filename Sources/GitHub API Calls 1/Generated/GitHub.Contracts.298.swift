public import GitHub
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_3
public import GitHub_Types
public import GitHub_Types_2
public import HTTP
public import HTTP_Router_Reply
public import JSON

extension GitHub.Path.Orgs.Item {
    public struct Repos: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
    }
}

extension GitHub.Path.Orgs.Item {
    public var repos: GitHub.Path.Orgs.Item.Repos { .init(contract: contract, org: org) }
}

extension GitHub.Path.Orgs.Item.Repos {
    public func list(
        type: GitHubContracts3.Orgs.Repos.Request.ListQuery.TypeValue? = nil,
        sort: GitHubContracts3.Orgs.Repos.Request.ListQuery.Sort? = nil,
        direction: GitHubContracts3.Orgs.Repos.Request.ListQuery.Direction? = nil,
        perPage: Int64? = nil,
        page: Int64? = nil
    ) async throws(GitHub.Failure) -> [GitHub.MinimalRepository] {
        try await self.contract.orgs.repos.list(org: self.org, GitHubContracts3.Orgs.Repos.Request.ListQuery(type: type, sort: sort, direction: direction, perPage: perPage, page: page)).body
    }

    public func create(
        name: Swift.String,
        description: Swift.String? = nil,
        homepage: Swift.String? = nil,
        private: Bool? = nil,
        visibility: GitHubContracts3.Orgs.Repos.Request.Create.Visibility? = nil,
        hasIssues: Bool? = nil,
        hasProjects: Bool? = nil,
        hasWiki: Bool? = nil,
        hasDownloads: Bool? = nil,
        isTemplate: Bool? = nil,
        teamId: Int64? = nil,
        autoInit: Bool? = nil,
        gitignoreTemplate: Swift.String? = nil,
        licenseTemplate: Swift.String? = nil,
        allowSquashMerge: Bool? = nil,
        allowMergeCommit: Bool? = nil,
        allowRebaseMerge: Bool? = nil,
        allowAutoMerge: Bool? = nil,
        deleteBranchOnMerge: Bool? = nil,
        useSquashPrTitleAsDefault: Bool? = nil,
        squashMergeCommitTitle: GitHubContracts3.Orgs.Repos.Request.Create.SquashMergeCommitTitle? = nil,
        squashMergeCommitMessage: GitHubContracts3.Orgs.Repos.Request.Create.SquashMergeCommitMessage? = nil,
        mergeCommitTitle: GitHubContracts3.Orgs.Repos.Request.Create.MergeCommitTitle? = nil,
        mergeCommitMessage: GitHubContracts3.Orgs.Repos.Request.Create.MergeCommitMessage? = nil,
        hashAlgorithm: GitHubContracts3.Orgs.Repos.Request.Create.HashAlgorithm? = nil,
        customProperties: JSON? = nil
    ) async throws(GitHub.Failure) -> GitHub.FullRepository {
        try await self.contract.orgs.repos.create(
            org: self.org,
            GitHubContracts3.Orgs.Repos.Request.Create(
                name: name,
                description: description,
                homepage: homepage,
                private: `private`,
                visibility: visibility,
                hasIssues: hasIssues,
                hasProjects: hasProjects,
                hasWiki: hasWiki,
                hasDownloads: hasDownloads,
                isTemplate: isTemplate,
                teamId: teamId,
                autoInit: autoInit,
                gitignoreTemplate: gitignoreTemplate,
                licenseTemplate: licenseTemplate,
                allowSquashMerge: allowSquashMerge,
                allowMergeCommit: allowMergeCommit,
                allowRebaseMerge: allowRebaseMerge,
                allowAutoMerge: allowAutoMerge,
                deleteBranchOnMerge: deleteBranchOnMerge,
                useSquashPrTitleAsDefault: useSquashPrTitleAsDefault,
                squashMergeCommitTitle: squashMergeCommitTitle,
                squashMergeCommitMessage: squashMergeCommitMessage,
                mergeCommitTitle: mergeCommitTitle,
                mergeCommitMessage: mergeCommitMessage,
                hashAlgorithm: hashAlgorithm,
                customProperties: customProperties
            )
        ).body
    }

    public func listReply(
        type: GitHubContracts3.Orgs.Repos.Request.ListQuery.TypeValue? = nil,
        sort: GitHubContracts3.Orgs.Repos.Request.ListQuery.Sort? = nil,
        direction: GitHubContracts3.Orgs.Repos.Request.ListQuery.Direction? = nil,
        perPage: Int64? = nil,
        page: Int64? = nil
    ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts3.Orgs.Repos.Reply.ListHeaders, [GitHub.MinimalRepository]> {
        try await self.contract.orgs.repos.list(org: self.org, GitHubContracts3.Orgs.Repos.Request.ListQuery(type: type, sort: sort, direction: direction, perPage: perPage, page: page))
    }

    public func createReply(
        name: Swift.String,
        description: Swift.String? = nil,
        homepage: Swift.String? = nil,
        private: Bool? = nil,
        visibility: GitHubContracts3.Orgs.Repos.Request.Create.Visibility? = nil,
        hasIssues: Bool? = nil,
        hasProjects: Bool? = nil,
        hasWiki: Bool? = nil,
        hasDownloads: Bool? = nil,
        isTemplate: Bool? = nil,
        teamId: Int64? = nil,
        autoInit: Bool? = nil,
        gitignoreTemplate: Swift.String? = nil,
        licenseTemplate: Swift.String? = nil,
        allowSquashMerge: Bool? = nil,
        allowMergeCommit: Bool? = nil,
        allowRebaseMerge: Bool? = nil,
        allowAutoMerge: Bool? = nil,
        deleteBranchOnMerge: Bool? = nil,
        useSquashPrTitleAsDefault: Bool? = nil,
        squashMergeCommitTitle: GitHubContracts3.Orgs.Repos.Request.Create.SquashMergeCommitTitle? = nil,
        squashMergeCommitMessage: GitHubContracts3.Orgs.Repos.Request.Create.SquashMergeCommitMessage? = nil,
        mergeCommitTitle: GitHubContracts3.Orgs.Repos.Request.Create.MergeCommitTitle? = nil,
        mergeCommitMessage: GitHubContracts3.Orgs.Repos.Request.Create.MergeCommitMessage? = nil,
        hashAlgorithm: GitHubContracts3.Orgs.Repos.Request.Create.HashAlgorithm? = nil,
        customProperties: JSON? = nil
    ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts3.Orgs.Repos.Reply.CreateHeaders, GitHub.FullRepository> {
        try await self.contract.orgs.repos.create(
            org: self.org,
            GitHubContracts3.Orgs.Repos.Request.Create(
                name: name,
                description: description,
                homepage: homepage,
                private: `private`,
                visibility: visibility,
                hasIssues: hasIssues,
                hasProjects: hasProjects,
                hasWiki: hasWiki,
                hasDownloads: hasDownloads,
                isTemplate: isTemplate,
                teamId: teamId,
                autoInit: autoInit,
                gitignoreTemplate: gitignoreTemplate,
                licenseTemplate: licenseTemplate,
                allowSquashMerge: allowSquashMerge,
                allowMergeCommit: allowMergeCommit,
                allowRebaseMerge: allowRebaseMerge,
                allowAutoMerge: allowAutoMerge,
                deleteBranchOnMerge: deleteBranchOnMerge,
                useSquashPrTitleAsDefault: useSquashPrTitleAsDefault,
                squashMergeCommitTitle: squashMergeCommitTitle,
                squashMergeCommitMessage: squashMergeCommitMessage,
                mergeCommitTitle: mergeCommitTitle,
                mergeCommitMessage: mergeCommitMessage,
                hashAlgorithm: hashAlgorithm,
                customProperties: customProperties
            )
        )
    }
}
