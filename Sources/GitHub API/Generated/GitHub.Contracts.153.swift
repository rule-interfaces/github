public import Coder
public import GitHub
public import GitHub_API_Calls_1
public import GitHub_API_Contracts_10
public import GitHub_Types
public import GitHub_Types_2
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3339

extension GitHub.Path.User {
    public struct Repos: Sendable {
        package let contract: GitHubContracts.API
    }
}

extension GitHub.Path.User {
    public var repos: GitHub.Path.User.Repos { .init(contract: contract) }
}

extension GitHub.Path.User.Repos {
    public func list(
        visibility: GitHubContracts10.User.Repos.Request.ListQuery.Visibility? = nil,
        affiliation: Swift.String? = nil,
        type: GitHubContracts10.User.Repos.Request.ListQuery.TypeValue? = nil,
        sort: GitHubContracts10.User.Repos.Request.ListQuery.Sort? = nil,
        direction: GitHubContracts10.User.Repos.Request.ListQuery.Direction? = nil,
        perPage: Int64? = nil,
        page: Int64? = nil,
        since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        before: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(GitHub.Failure) -> [GitHub.Repository] {
        try await self.contract.user.repos.list(
            GitHubContracts10.User.Repos.Request.ListQuery(
                visibility: visibility,
                affiliation: affiliation,
                type: type,
                sort: sort,
                direction: direction,
                perPage: perPage,
                page: page,
                since: since,
                before: before
            )
        ).body
    }

    public func create(
        name: Swift.String,
        description: Swift.String? = nil,
        homepage: Swift.String? = nil,
        private: Bool? = nil,
        hasIssues: Bool? = nil,
        hasProjects: Bool? = nil,
        hasWiki: Bool? = nil,
        hasDiscussions: Bool? = nil,
        teamId: Int64? = nil,
        autoInit: Bool? = nil,
        gitignoreTemplate: Swift.String? = nil,
        licenseTemplate: Swift.String? = nil,
        allowSquashMerge: Bool? = nil,
        allowMergeCommit: Bool? = nil,
        allowRebaseMerge: Bool? = nil,
        allowAutoMerge: Bool? = nil,
        deleteBranchOnMerge: Bool? = nil,
        squashMergeCommitTitle: GitHubContracts10.User.Repos.Request.Create.SquashMergeCommitTitle? = nil,
        squashMergeCommitMessage: GitHubContracts10.User.Repos.Request.Create.SquashMergeCommitMessage? = nil,
        mergeCommitTitle: GitHubContracts10.User.Repos.Request.Create.MergeCommitTitle? = nil,
        mergeCommitMessage: GitHubContracts10.User.Repos.Request.Create.MergeCommitMessage? = nil,
        hasDownloads: Bool? = nil,
        isTemplate: Bool? = nil,
        hashAlgorithm: GitHubContracts10.User.Repos.Request.Create.HashAlgorithm? = nil
    ) async throws(GitHub.Failure) -> GitHub.FullRepository {
        try await self.contract.user.repos.create(
            GitHubContracts10.User.Repos.Request.Create(
                name: name,
                description: description,
                homepage: homepage,
                private: `private`,
                hasIssues: hasIssues,
                hasProjects: hasProjects,
                hasWiki: hasWiki,
                hasDiscussions: hasDiscussions,
                teamId: teamId,
                autoInit: autoInit,
                gitignoreTemplate: gitignoreTemplate,
                licenseTemplate: licenseTemplate,
                allowSquashMerge: allowSquashMerge,
                allowMergeCommit: allowMergeCommit,
                allowRebaseMerge: allowRebaseMerge,
                allowAutoMerge: allowAutoMerge,
                deleteBranchOnMerge: deleteBranchOnMerge,
                squashMergeCommitTitle: squashMergeCommitTitle,
                squashMergeCommitMessage: squashMergeCommitMessage,
                mergeCommitTitle: mergeCommitTitle,
                mergeCommitMessage: mergeCommitMessage,
                hasDownloads: hasDownloads,
                isTemplate: isTemplate,
                hashAlgorithm: hashAlgorithm
            )
        ).body
    }

    public func listReply(
        visibility: GitHubContracts10.User.Repos.Request.ListQuery.Visibility? = nil,
        affiliation: Swift.String? = nil,
        type: GitHubContracts10.User.Repos.Request.ListQuery.TypeValue? = nil,
        sort: GitHubContracts10.User.Repos.Request.ListQuery.Sort? = nil,
        direction: GitHubContracts10.User.Repos.Request.ListQuery.Direction? = nil,
        perPage: Int64? = nil,
        page: Int64? = nil,
        since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        before: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts10.User.Repos.Reply.ListHeaders, [GitHub.Repository]> {
        try await self.contract.user.repos.list(
            GitHubContracts10.User.Repos.Request.ListQuery(
                visibility: visibility,
                affiliation: affiliation,
                type: type,
                sort: sort,
                direction: direction,
                perPage: perPage,
                page: page,
                since: since,
                before: before
            )
        )
    }

    public func createReply(
        name: Swift.String,
        description: Swift.String? = nil,
        homepage: Swift.String? = nil,
        private: Bool? = nil,
        hasIssues: Bool? = nil,
        hasProjects: Bool? = nil,
        hasWiki: Bool? = nil,
        hasDiscussions: Bool? = nil,
        teamId: Int64? = nil,
        autoInit: Bool? = nil,
        gitignoreTemplate: Swift.String? = nil,
        licenseTemplate: Swift.String? = nil,
        allowSquashMerge: Bool? = nil,
        allowMergeCommit: Bool? = nil,
        allowRebaseMerge: Bool? = nil,
        allowAutoMerge: Bool? = nil,
        deleteBranchOnMerge: Bool? = nil,
        squashMergeCommitTitle: GitHubContracts10.User.Repos.Request.Create.SquashMergeCommitTitle? = nil,
        squashMergeCommitMessage: GitHubContracts10.User.Repos.Request.Create.SquashMergeCommitMessage? = nil,
        mergeCommitTitle: GitHubContracts10.User.Repos.Request.Create.MergeCommitTitle? = nil,
        mergeCommitMessage: GitHubContracts10.User.Repos.Request.Create.MergeCommitMessage? = nil,
        hasDownloads: Bool? = nil,
        isTemplate: Bool? = nil,
        hashAlgorithm: GitHubContracts10.User.Repos.Request.Create.HashAlgorithm? = nil
    ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts10.User.Repos.Reply.CreateHeaders, GitHub.FullRepository> {
        try await self.contract.user.repos.create(
            GitHubContracts10.User.Repos.Request.Create(
                name: name,
                description: description,
                homepage: homepage,
                private: `private`,
                hasIssues: hasIssues,
                hasProjects: hasProjects,
                hasWiki: hasWiki,
                hasDiscussions: hasDiscussions,
                teamId: teamId,
                autoInit: autoInit,
                gitignoreTemplate: gitignoreTemplate,
                licenseTemplate: licenseTemplate,
                allowSquashMerge: allowSquashMerge,
                allowMergeCommit: allowMergeCommit,
                allowRebaseMerge: allowRebaseMerge,
                allowAutoMerge: allowAutoMerge,
                deleteBranchOnMerge: deleteBranchOnMerge,
                squashMergeCommitTitle: squashMergeCommitTitle,
                squashMergeCommitMessage: squashMergeCommitMessage,
                mergeCommitTitle: mergeCommitTitle,
                mergeCommitMessage: mergeCommitMessage,
                hasDownloads: hasDownloads,
                isTemplate: isTemplate,
                hashAlgorithm: hashAlgorithm
            )
        )
    }
}
