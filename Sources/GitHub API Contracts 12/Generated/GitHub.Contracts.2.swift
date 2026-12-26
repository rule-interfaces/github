import Coder_Macros
public import Form
public import Form_Macros
public import GitHub
public import GitHub_API_Contracts_4
public import GitHub_API_Contracts_5
public import GitHub_API_Contracts_6
public import GitHub_API_Contracts_7
public import GitHub_Types
public import GitHub_Types_1
public import GitHub_Types_2
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension GitHubContracts12 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Repos: Repos.Interface, Sendable {
        public protocol Interface {
            var actions: GitHubContracts4.Repos.Actions { get }
            var activity: GitHubContracts4.Repos.Activity { get }
            var agents: GitHubContracts4.Repos.Agents { get }
            var assignees: GitHubContracts4.Repos.Assignees { get }
            var attestations: GitHubContracts4.Repos.Attestations { get }
            var autolinks: GitHubContracts4.Repos.Autolinks { get }
            var automatedSecurityFixes: GitHubContracts4.Repos.AutomatedSecurityFixes { get }
            var branches: GitHubContracts4.Repos.Branches { get }
            var checkRuns: GitHubContracts5.Repos.CheckRuns { get }
            var checkSuites: GitHubContracts5.Repos.CheckSuites { get }
            var codeQuality: GitHubContracts5.Repos.CodeQuality { get }
            var codeScanning: GitHubContracts5.Repos.CodeScanning { get }
            var codeSecurityConfiguration: GitHubContracts5.Repos.CodeSecurityConfiguration { get }
            var codeowners: GitHubContracts5.Repos.Codeowners { get }
            var codespaces: GitHubContracts5.Repos.Codespaces { get }
            var collaborators: GitHubContracts5.Repos.Collaborators { get }
            var comments: GitHubContracts5.Repos.Comments { get }
            var commits: GitHubContracts5.Repos.Commits { get }
            var community: GitHubContracts5.Repos.Community { get }
            var compare: GitHubContracts5.Repos.Compare { get }
            var contents: GitHubContracts5.Repos.Contents { get }
            var contributors: GitHubContracts5.Repos.Contributors { get }
            var copilot: GitHubContracts5.Repos.Copilot { get }
            var dependabot: GitHubContracts5.Repos.Dependabot { get }
            var dependencyGraph: GitHubContracts5.Repos.DependencyGraph { get }
            var deployments: GitHubContracts5.Repos.Deployments { get }
            var environments: GitHubContracts5.Repos.Environments { get }
            var events: GitHubContracts5.Repos.Events { get }
            var forks: GitHubContracts5.Repos.Forks { get }
            var git: GitHubContracts6.Repos.Git { get }
            var hashAlgorithm: GitHubContracts6.Repos.HashAlgorithm { get }
            var hooks: GitHubContracts6.Repos.Hooks { get }
            var immutableReleases: GitHubContracts6.Repos.ImmutableReleases { get }
            var `import`: GitHubContracts6.Repos.Import { get }
            var installation: GitHubContracts6.Repos.Installation { get }
            var interactionLimits: GitHubContracts6.Repos.InteractionLimits { get }
            var invitations: GitHubContracts6.Repos.Invitations { get }
            var issueTypes: GitHubContracts6.Repos.IssueTypes { get }
            var issues: GitHubContracts6.Repos.Issues { get }
            var keys: GitHubContracts6.Repos.Keys { get }
            var labels: GitHubContracts6.Repos.Labels { get }
            var languages: GitHubContracts6.Repos.Languages { get }
            var license: GitHubContracts6.Repos.License { get }
            var milestones: GitHubContracts6.Repos.Milestones { get }
            var notifications: GitHubContracts6.Repos.Notifications { get }
            var pages: GitHubContracts6.Repos.Pages { get }
            var planningStatuses: GitHubContracts7.Repos.PlanningStatuses { get }
            var privateVulnerabilityReporting: GitHubContracts7.Repos.PrivateVulnerabilityReporting { get }
            var properties: GitHubContracts7.Repos.Properties { get }
            var pulls: GitHubContracts7.Repos.Pulls { get }
            var readme: GitHubContracts7.Repos.Readme { get }
            var releases: GitHubContracts7.Repos.Releases { get }
            var rules: GitHubContracts7.Repos.Rules { get }
            var rulesets: GitHubContracts7.Repos.Rulesets { get }
            var secretScanning: GitHubContracts7.Repos.SecretScanning { get }
            var securityAdvisories: GitHubContracts7.Repos.SecurityAdvisories { get }
            var stacks: GitHubContracts7.Repos.Stacks { get }
            var stargazers: GitHubContracts7.Repos.Stargazers { get }
            var stats: GitHubContracts7.Repos.Stats { get }
            var statuses: GitHubContracts7.Repos.Statuses { get }
            var subscribers: GitHubContracts7.Repos.Subscribers { get }
            var subscription: GitHubContracts7.Repos.Subscription { get }
            var tags: GitHubContracts7.Repos.Tags { get }
            var tarball: GitHubContracts7.Repos.Tarball { get }
            var teams: GitHubContracts7.Repos.Teams { get }
            var topics: GitHubContracts7.Repos.Topics { get }
            var traffic: GitHubContracts7.Repos.Traffic { get }
            var vulnerabilityAlerts: GitHubContracts7.Repos.VulnerabilityAlerts { get }
            var zipball: GitHubContracts7.Repos.Zipball { get }
            func get(owner: Swift.String, repo: Swift.String) async throws(GitHub.Failure) -> GitHub.FullRepository
            func update(owner: Swift.String, repo: Swift.String, _ request: GitHubContracts12.Repos.Request.Update) async throws(GitHub.Failure) -> GitHub.FullRepository
            func delete(owner: Swift.String, repo: Swift.String) async throws(GitHub.Failure)
            func dispatches(owner: Swift.String, repo: Swift.String, _ request: GitHubContracts12.Repos.Request.Dispatches) async throws(GitHub.Failure)
            func mergeUpstream(owner: Swift.String, repo: Swift.String, _ request: GitHubContracts12.Repos.Request.MergeUpstream) async throws(GitHub.Failure) -> GitHub.MergedUpstream
            func merges(
                owner: Swift.String,
                repo: Swift.String,
                _ request: GitHubContracts12.Repos.Request.Merges
            ) async throws(GitHub.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, GitHub.Commit?>
            func transfer(owner: Swift.String, repo: Swift.String, _ request: GitHubContracts12.Repos.Request.Transfer) async throws(GitHub.Failure) -> GitHub.MinimalRepository
            func generate(
                templateOwner: Swift.String,
                templateRepo: Swift.String,
                _ request: GitHubContracts12.Repos.Request.Generate
            ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts12.Repos.Reply.GenerateHeaders, GitHub.FullRepository>
        }
    }
}

extension GitHubContracts12.Repos: HTTP.Interface {}

extension GitHubContracts12.Repos.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "repos"
        \.owner
        \.repo
    }
}

extension GitHubContracts12.Repos.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "repos"
        \.owner
        \.repo
        HTTP.Body.json(GitHubContracts12.Repos.Request.Update.self)
    }
}

extension GitHubContracts12.Repos.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "repos"
        \.owner
        \.repo
    }
}

extension GitHubContracts12.Repos.Dispatches: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "repos"
        \.owner
        \.repo
        "dispatches"
        HTTP.Body.json(GitHubContracts12.Repos.Request.Dispatches.self)
    }
}

extension GitHubContracts12.Repos.MergeUpstream: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "repos"
        \.owner
        \.repo
        "merge-upstream"
        HTTP.Body.json(GitHubContracts12.Repos.Request.MergeUpstream.self)
    }
}

extension GitHubContracts12.Repos.Merges: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "repos"
        \.owner
        \.repo
        "merges"
        HTTP.Body.json(GitHubContracts12.Repos.Request.Merges.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.Optional<HTTP.Reply.JSON<GitHub.Commit.Codec>>>, GitHub.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.Optional(HTTP.Reply.JSON(GitHub.Commit.coder))), or: GitHub.Failure.refusal)
    }
}

extension GitHubContracts12.Repos.Transfer: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "repos"
        \.owner
        \.repo
        "transfer"
        HTTP.Body.json(GitHubContracts12.Repos.Request.Transfer.self)
    }
}

extension GitHubContracts12.Repos.Generate: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "repos"
        \.templateOwner
        \.templateRepo
        "generate"
        HTTP.Body.json(GitHubContracts12.Repos.Request.Generate.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, GitHubContracts12.Repos.Reply.GenerateHeaders>, HTTP.Reply.JSON<GitHub.FullRepository.Codec>>, GitHub.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(GitHubContracts12.Repos.Reply.GenerateHeaders.self), HTTP.Reply.JSON(GitHub.FullRepository.coder)), or: GitHub.Failure.refusal)
    }
}

extension GitHubContracts12.Repos {
    public enum Request {}
}

extension GitHubContracts12.Repos.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: Swift.String?
        public var description: Swift.String?
        public var homepage: Swift.String?
        public var `private`: Bool?
        public var visibility: GitHubContracts12.Repos.Request.Update.Visibility?
        public var securityAndAnalysis: GitHubContracts12.Repos.Request.Update.SecurityAndAnalysis?
        public var hasIssues: Bool?
        public var hasProjects: Bool?
        public var hasWiki: Bool?
        public var hasPullRequests: Bool?
        public var pullRequestCreationPolicy: GitHubContracts12.Repos.Request.Update.PullRequestCreationPolicy?
        public var isTemplate: Bool?
        public var defaultBranch: Swift.String?
        public var allowSquashMerge: Bool?
        public var allowMergeCommit: Bool?
        public var allowRebaseMerge: Bool?
        public var allowAutoMerge: Bool?
        public var deleteBranchOnMerge: Bool?
        public var allowUpdateBranch: Bool?
        public var useSquashPrTitleAsDefault: Bool?
        public var squashMergeCommitTitle: GitHubContracts12.Repos.Request.Update.SquashMergeCommitTitle?
        public var squashMergeCommitMessage: GitHubContracts12.Repos.Request.Update.SquashMergeCommitMessage?
        public var mergeCommitTitle: GitHubContracts12.Repos.Request.Update.MergeCommitTitle?
        public var mergeCommitMessage: GitHubContracts12.Repos.Request.Update.MergeCommitMessage?
        public var archived: Bool?
        public var allowForking: Bool?
        public var webCommitSignoffRequired: Bool?

        public init(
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
        ) {
            self.name = name
            self.description = description
            self.homepage = homepage
            self.`private` = `private`
            self.visibility = visibility
            self.securityAndAnalysis = securityAndAnalysis
            self.hasIssues = hasIssues
            self.hasProjects = hasProjects
            self.hasWiki = hasWiki
            self.hasPullRequests = hasPullRequests
            self.pullRequestCreationPolicy = pullRequestCreationPolicy
            self.isTemplate = isTemplate
            self.defaultBranch = defaultBranch
            self.allowSquashMerge = allowSquashMerge
            self.allowMergeCommit = allowMergeCommit
            self.allowRebaseMerge = allowRebaseMerge
            self.allowAutoMerge = allowAutoMerge
            self.deleteBranchOnMerge = deleteBranchOnMerge
            self.allowUpdateBranch = allowUpdateBranch
            self.useSquashPrTitleAsDefault = useSquashPrTitleAsDefault
            self.squashMergeCommitTitle = squashMergeCommitTitle
            self.squashMergeCommitMessage = squashMergeCommitMessage
            self.mergeCommitTitle = mergeCommitTitle
            self.mergeCommitMessage = mergeCommitMessage
            self.archived = archived
            self.allowForking = allowForking
            self.webCommitSignoffRequired = webCommitSignoffRequired
        }
    }
}

extension GitHubContracts12.Repos.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Dispatches: Hashable, Sendable, JSON.Coded {
        public var eventType: Swift.String
        public var clientPayload: JSON?

        public init(eventType: Swift.String, clientPayload: JSON? = nil) {
            self.eventType = eventType
            self.clientPayload = clientPayload
        }
    }
}

extension GitHubContracts12.Repos.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MergeUpstream: Hashable, Sendable, JSON.Coded {
        public var branch: Swift.String

        public init(branch: Swift.String) {
            self.branch = branch
        }
    }
}

extension GitHubContracts12.Repos.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Merges: Hashable, Sendable, JSON.Coded {
        public var base: Swift.String
        public var head: Swift.String
        public var commitMessage: Swift.String?

        public init(base: Swift.String, head: Swift.String, commitMessage: Swift.String? = nil) {
            self.base = base
            self.head = head
            self.commitMessage = commitMessage
        }
    }
}

extension GitHubContracts12.Repos.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Transfer: Hashable, Sendable, JSON.Coded {
        public var newOwner: Swift.String
        public var newName: Swift.String?
        public var customProperties: [Swift.String: GitHubContracts12.Repos.Request.Transfer.CustomProperties]?
        public var teamIds: [Int64]?

        public init(newOwner: Swift.String, newName: Swift.String? = nil, customProperties: [Swift.String: GitHubContracts12.Repos.Request.Transfer.CustomProperties]? = nil, teamIds: [Int64]? = nil) {
            self.newOwner = newOwner
            self.newName = newName
            self.customProperties = customProperties
            self.teamIds = teamIds
        }
    }
}

extension GitHubContracts12.Repos.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Generate: Hashable, Sendable, JSON.Coded {
        public var name: Swift.String
        public var owner: Swift.String?
        public var description: Swift.String?
        public var includeAllBranches: Bool?
        public var `private`: Bool?
        public var customProperties: JSON?

        public init(name: Swift.String, owner: Swift.String? = nil, description: Swift.String? = nil, includeAllBranches: Bool? = nil, private: Bool? = nil, customProperties: JSON? = nil) {
            self.name = name
            self.owner = owner
            self.description = description
            self.includeAllBranches = includeAllBranches
            self.`private` = `private`
            self.customProperties = customProperties
        }
    }
}

extension GitHubContracts12.Repos {
    public enum Reply {}
}

extension GitHubContracts12.Repos.Reply {
    public struct GenerateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var location: Swift.String?

        public init(location: Swift.String? = nil) {
            self.location = location
        }
    }
}

extension GitHubContracts12.Repos.Request.Update.Visibility {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "public": .`public`
            case "private": .`private`
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .`public`: "public"
        case .`private`: "private"
        case .other(let value): value
        }
    }
}

extension GitHubContracts12.Repos.Request.Update.SecurityAndAnalysis.SecretScanningDelegatedBypassOptions.Reviewers.ReviewerType {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "TEAM": .team
            case "ROLE": .role
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .team: "TEAM"
        case .role: "ROLE"
        case .other(let value): value
        }
    }
}

extension GitHubContracts12.Repos.Request.Update.SecurityAndAnalysis.SecretScanningDelegatedBypassOptions.Reviewers.Mode {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "ALWAYS": .always
            case "EXEMPT": .exempt
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .always: "ALWAYS"
        case .exempt: "EXEMPT"
        case .other(let value): value
        }
    }
}

extension GitHubContracts12.Repos.Request.Update.SecurityAndAnalysis.SecretScanningDelegatedBypassOptions.Reviewers {
    public enum ReviewerType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case team
        case role
        case other(Swift.String)
    }
}

extension GitHubContracts12.Repos.Request.Update.SecurityAndAnalysis.SecretScanningDelegatedBypassOptions.Reviewers {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case always
        case exempt
        case other(Swift.String)
    }
}

extension GitHubContracts12.Repos.Request.Update.SecurityAndAnalysis.SecretScanningDelegatedBypassOptions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Reviewers: Hashable, Sendable, JSON.Coded {
        public var reviewerId: Int64
        public var reviewerType: GitHubContracts12.Repos.Request.Update.SecurityAndAnalysis.SecretScanningDelegatedBypassOptions.Reviewers.ReviewerType
        public var mode: GitHubContracts12.Repos.Request.Update.SecurityAndAnalysis.SecretScanningDelegatedBypassOptions.Reviewers.Mode?

        public init(
            reviewerId: Int64,
            reviewerType: GitHubContracts12.Repos.Request.Update.SecurityAndAnalysis.SecretScanningDelegatedBypassOptions.Reviewers.ReviewerType,
            mode: GitHubContracts12.Repos.Request.Update.SecurityAndAnalysis.SecretScanningDelegatedBypassOptions.Reviewers.Mode? = nil
        ) {
            self.reviewerId = reviewerId
            self.reviewerType = reviewerType
            self.mode = mode
        }
    }
}

extension GitHubContracts12.Repos.Request.Update.SecurityAndAnalysis {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdvancedSecurity: Hashable, Sendable, JSON.Coded {
        public var status: Swift.String?

        public init(status: Swift.String? = nil) {
            self.status = status
        }
    }
}

extension GitHubContracts12.Repos.Request.Update.SecurityAndAnalysis {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CodeSecurity: Hashable, Sendable, JSON.Coded {
        public var status: Swift.String?

        public init(status: Swift.String? = nil) {
            self.status = status
        }
    }
}

extension GitHubContracts12.Repos.Request.Update.SecurityAndAnalysis {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecretScanning: Hashable, Sendable, JSON.Coded {
        public var status: Swift.String?

        public init(status: Swift.String? = nil) {
            self.status = status
        }
    }
}

extension GitHubContracts12.Repos.Request.Update.SecurityAndAnalysis {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecretScanningPushProtection: Hashable, Sendable, JSON.Coded {
        public var status: Swift.String?

        public init(status: Swift.String? = nil) {
            self.status = status
        }
    }
}

extension GitHubContracts12.Repos.Request.Update.SecurityAndAnalysis {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecretScanningAiDetection: Hashable, Sendable, JSON.Coded {
        public var status: Swift.String?

        public init(status: Swift.String? = nil) {
            self.status = status
        }
    }
}

extension GitHubContracts12.Repos.Request.Update.SecurityAndAnalysis {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecretScanningNonProviderPatterns: Hashable, Sendable, JSON.Coded {
        public var status: Swift.String?

        public init(status: Swift.String? = nil) {
            self.status = status
        }
    }
}

extension GitHubContracts12.Repos.Request.Update.SecurityAndAnalysis {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecretScanningDelegatedAlertDismissal: Hashable, Sendable, JSON.Coded {
        public var status: Swift.String?

        public init(status: Swift.String? = nil) {
            self.status = status
        }
    }
}

extension GitHubContracts12.Repos.Request.Update.SecurityAndAnalysis {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecretScanningDelegatedBypass: Hashable, Sendable, JSON.Coded {
        public var status: Swift.String?

        public init(status: Swift.String? = nil) {
            self.status = status
        }
    }
}

extension GitHubContracts12.Repos.Request.Update.SecurityAndAnalysis {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecretScanningDelegatedBypassOptions: Hashable, Sendable, JSON.Coded {
        public var reviewers: [GitHubContracts12.Repos.Request.Update.SecurityAndAnalysis.SecretScanningDelegatedBypassOptions.Reviewers]?

        public init(reviewers: [GitHubContracts12.Repos.Request.Update.SecurityAndAnalysis.SecretScanningDelegatedBypassOptions.Reviewers]? = nil) {
            self.reviewers = reviewers
        }
    }
}

extension GitHubContracts12.Repos.Request.Update.PullRequestCreationPolicy {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "all": .all
            case "collaborators_only": .collaboratorsOnly
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .all: "all"
        case .collaboratorsOnly: "collaborators_only"
        case .other(let value): value
        }
    }
}

extension GitHubContracts12.Repos.Request.Update.SquashMergeCommitTitle {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "PR_TITLE": .prTitle
            case "COMMIT_OR_PR_TITLE": .commitOrPrTitle
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .prTitle: "PR_TITLE"
        case .commitOrPrTitle: "COMMIT_OR_PR_TITLE"
        case .other(let value): value
        }
    }
}

extension GitHubContracts12.Repos.Request.Update.SquashMergeCommitMessage {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "PR_BODY": .prBody
            case "COMMIT_MESSAGES": .commitMessages
            case "BLANK": .blank
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .prBody: "PR_BODY"
        case .commitMessages: "COMMIT_MESSAGES"
        case .blank: "BLANK"
        case .other(let value): value
        }
    }
}

extension GitHubContracts12.Repos.Request.Update.MergeCommitTitle {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "PR_TITLE": .prTitle
            case "MERGE_MESSAGE": .mergeMessage
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .prTitle: "PR_TITLE"
        case .mergeMessage: "MERGE_MESSAGE"
        case .other(let value): value
        }
    }
}

extension GitHubContracts12.Repos.Request.Update.MergeCommitMessage {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "PR_BODY": .prBody
            case "PR_TITLE": .prTitle
            case "BLANK": .blank
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .prBody: "PR_BODY"
        case .prTitle: "PR_TITLE"
        case .blank: "BLANK"
        case .other(let value): value
        }
    }
}

extension GitHubContracts12.Repos.Request.Update {
    public enum Visibility: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `public`
        case `private`
        case other(Swift.String)
    }
}

extension GitHubContracts12.Repos.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityAndAnalysis: Hashable, Sendable, JSON.Coded {
        public var advancedSecurity: GitHubContracts12.Repos.Request.Update.SecurityAndAnalysis.AdvancedSecurity?
        public var codeSecurity: GitHubContracts12.Repos.Request.Update.SecurityAndAnalysis.CodeSecurity?
        public var secretScanning: GitHubContracts12.Repos.Request.Update.SecurityAndAnalysis.SecretScanning?
        public var secretScanningPushProtection: GitHubContracts12.Repos.Request.Update.SecurityAndAnalysis.SecretScanningPushProtection?
        public var secretScanningAiDetection: GitHubContracts12.Repos.Request.Update.SecurityAndAnalysis.SecretScanningAiDetection?
        public var secretScanningNonProviderPatterns: GitHubContracts12.Repos.Request.Update.SecurityAndAnalysis.SecretScanningNonProviderPatterns?
        public var secretScanningDelegatedAlertDismissal: GitHubContracts12.Repos.Request.Update.SecurityAndAnalysis.SecretScanningDelegatedAlertDismissal?
        public var secretScanningDelegatedBypass: GitHubContracts12.Repos.Request.Update.SecurityAndAnalysis.SecretScanningDelegatedBypass?
        public var secretScanningDelegatedBypassOptions: GitHubContracts12.Repos.Request.Update.SecurityAndAnalysis.SecretScanningDelegatedBypassOptions?

        public init(
            advancedSecurity: GitHubContracts12.Repos.Request.Update.SecurityAndAnalysis.AdvancedSecurity? = nil,
            codeSecurity: GitHubContracts12.Repos.Request.Update.SecurityAndAnalysis.CodeSecurity? = nil,
            secretScanning: GitHubContracts12.Repos.Request.Update.SecurityAndAnalysis.SecretScanning? = nil,
            secretScanningPushProtection: GitHubContracts12.Repos.Request.Update.SecurityAndAnalysis.SecretScanningPushProtection? = nil,
            secretScanningAiDetection: GitHubContracts12.Repos.Request.Update.SecurityAndAnalysis.SecretScanningAiDetection? = nil,
            secretScanningNonProviderPatterns: GitHubContracts12.Repos.Request.Update.SecurityAndAnalysis.SecretScanningNonProviderPatterns? = nil,
            secretScanningDelegatedAlertDismissal: GitHubContracts12.Repos.Request.Update.SecurityAndAnalysis.SecretScanningDelegatedAlertDismissal? = nil,
            secretScanningDelegatedBypass: GitHubContracts12.Repos.Request.Update.SecurityAndAnalysis.SecretScanningDelegatedBypass? = nil,
            secretScanningDelegatedBypassOptions: GitHubContracts12.Repos.Request.Update.SecurityAndAnalysis.SecretScanningDelegatedBypassOptions? = nil
        ) {
            self.advancedSecurity = advancedSecurity
            self.codeSecurity = codeSecurity
            self.secretScanning = secretScanning
            self.secretScanningPushProtection = secretScanningPushProtection
            self.secretScanningAiDetection = secretScanningAiDetection
            self.secretScanningNonProviderPatterns = secretScanningNonProviderPatterns
            self.secretScanningDelegatedAlertDismissal = secretScanningDelegatedAlertDismissal
            self.secretScanningDelegatedBypass = secretScanningDelegatedBypass
            self.secretScanningDelegatedBypassOptions = secretScanningDelegatedBypassOptions
        }
    }
}

extension GitHubContracts12.Repos.Request.Update {
    public enum PullRequestCreationPolicy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case collaboratorsOnly
        case other(Swift.String)
    }
}

extension GitHubContracts12.Repos.Request.Update {
    public enum SquashMergeCommitTitle: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case prTitle
        case commitOrPrTitle
        case other(Swift.String)
    }
}

extension GitHubContracts12.Repos.Request.Update {
    public enum SquashMergeCommitMessage: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case prBody
        case commitMessages
        case blank
        case other(Swift.String)
    }
}

extension GitHubContracts12.Repos.Request.Update {
    public enum MergeCommitTitle: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case prTitle
        case mergeMessage
        case other(Swift.String)
    }
}

extension GitHubContracts12.Repos.Request.Update {
    public enum MergeCommitMessage: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case prBody
        case prTitle
        case blank
        case other(Swift.String)
    }
}

extension GitHubContracts12.Repos.Request.Transfer.CustomProperties {
    public static var coder: GitHub.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try Swift.String.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(Swift.String.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try Swift.String.coder.json(value)
                case .list(let value): try JSON.Array(Swift.String.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension GitHubContracts12.Repos.Request.Transfer {
    public enum CustomProperties: Hashable, Sendable, JSON.Coded {
        indirect case text(Swift.String)
        indirect case list([Swift.String])
        case other(JSON)
    }
}

extension GitHubContracts12.Repos.Reply.GenerateHeaders {
    public static var names: [Swift.String] { ["Location"] }
    public static var lists: [Swift.String] { [] }
    public static var prefixes: [Swift.String] { [] }

    public init(values: Values, prefixed: [Swift.String: [Swift.String: Swift.String]]) {
        self.init(location: values.location)
    }

    public var values: Values { .init(location: location) }

    public var prefixed: [Swift.String: [Swift.String: Swift.String]] { [:] }
}

extension GitHubContracts12.Repos.Reply.GenerateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Location")
        public var location: Swift.String?

        public init(location: Swift.String? = nil) {
            self.location = location
        }
    }
}

extension GitHubContracts12.Repos {
    public typealias Actions = GitHubContracts4.Repos.Actions
}

extension GitHubContracts12.Repos {
    public typealias Activity = GitHubContracts4.Repos.Activity
}

extension GitHubContracts12.Repos {
    public typealias Agents = GitHubContracts4.Repos.Agents
}

extension GitHubContracts12.Repos {
    public typealias Assignees = GitHubContracts4.Repos.Assignees
}

extension GitHubContracts12.Repos {
    public typealias Attestations = GitHubContracts4.Repos.Attestations
}

extension GitHubContracts12.Repos {
    public typealias Autolinks = GitHubContracts4.Repos.Autolinks
}

extension GitHubContracts12.Repos {
    public typealias AutomatedSecurityFixes = GitHubContracts4.Repos.AutomatedSecurityFixes
}

extension GitHubContracts12.Repos {
    public typealias Branches = GitHubContracts4.Repos.Branches
}

extension GitHubContracts12.Repos {
    public typealias CheckRuns = GitHubContracts5.Repos.CheckRuns
}

extension GitHubContracts12.Repos {
    public typealias CheckSuites = GitHubContracts5.Repos.CheckSuites
}

extension GitHubContracts12.Repos {
    public typealias CodeQuality = GitHubContracts5.Repos.CodeQuality
}

extension GitHubContracts12.Repos {
    public typealias CodeScanning = GitHubContracts5.Repos.CodeScanning
}

extension GitHubContracts12.Repos {
    public typealias CodeSecurityConfiguration = GitHubContracts5.Repos.CodeSecurityConfiguration
}

extension GitHubContracts12.Repos {
    public typealias Codeowners = GitHubContracts5.Repos.Codeowners
}

extension GitHubContracts12.Repos {
    public typealias Codespaces = GitHubContracts5.Repos.Codespaces
}

extension GitHubContracts12.Repos {
    public typealias Collaborators = GitHubContracts5.Repos.Collaborators
}

extension GitHubContracts12.Repos {
    public typealias Comments = GitHubContracts5.Repos.Comments
}

extension GitHubContracts12.Repos {
    public typealias Commits = GitHubContracts5.Repos.Commits
}

extension GitHubContracts12.Repos {
    public typealias Community = GitHubContracts5.Repos.Community
}

extension GitHubContracts12.Repos {
    public typealias Compare = GitHubContracts5.Repos.Compare
}

extension GitHubContracts12.Repos {
    public typealias Contents = GitHubContracts5.Repos.Contents
}

extension GitHubContracts12.Repos {
    public typealias Contributors = GitHubContracts5.Repos.Contributors
}

extension GitHubContracts12.Repos {
    public typealias Copilot = GitHubContracts5.Repos.Copilot
}

extension GitHubContracts12.Repos {
    public typealias Dependabot = GitHubContracts5.Repos.Dependabot
}

extension GitHubContracts12.Repos {
    public typealias DependencyGraph = GitHubContracts5.Repos.DependencyGraph
}

extension GitHubContracts12.Repos {
    public typealias Deployments = GitHubContracts5.Repos.Deployments
}

extension GitHubContracts12.Repos {
    public typealias Environments = GitHubContracts5.Repos.Environments
}

extension GitHubContracts12.Repos {
    public typealias Events = GitHubContracts5.Repos.Events
}

extension GitHubContracts12.Repos {
    public typealias Forks = GitHubContracts5.Repos.Forks
}

extension GitHubContracts12.Repos {
    public typealias Git = GitHubContracts6.Repos.Git
}

extension GitHubContracts12.Repos {
    public typealias HashAlgorithm = GitHubContracts6.Repos.HashAlgorithm
}

extension GitHubContracts12.Repos {
    public typealias Hooks = GitHubContracts6.Repos.Hooks
}

extension GitHubContracts12.Repos {
    public typealias ImmutableReleases = GitHubContracts6.Repos.ImmutableReleases
}

extension GitHubContracts12.Repos {
    public typealias Import = GitHubContracts6.Repos.Import
}

extension GitHubContracts12.Repos {
    public typealias Installation = GitHubContracts6.Repos.Installation
}

extension GitHubContracts12.Repos {
    public typealias InteractionLimits = GitHubContracts6.Repos.InteractionLimits
}

extension GitHubContracts12.Repos {
    public typealias Invitations = GitHubContracts6.Repos.Invitations
}

extension GitHubContracts12.Repos {
    public typealias IssueTypes = GitHubContracts6.Repos.IssueTypes
}

extension GitHubContracts12.Repos {
    public typealias Issues = GitHubContracts6.Repos.Issues
}

extension GitHubContracts12.Repos {
    public typealias Keys = GitHubContracts6.Repos.Keys
}

extension GitHubContracts12.Repos {
    public typealias Labels = GitHubContracts6.Repos.Labels
}

extension GitHubContracts12.Repos {
    public typealias Languages = GitHubContracts6.Repos.Languages
}

extension GitHubContracts12.Repos {
    public typealias License = GitHubContracts6.Repos.License
}

extension GitHubContracts12.Repos {
    public typealias Milestones = GitHubContracts6.Repos.Milestones
}

extension GitHubContracts12.Repos {
    public typealias Notifications = GitHubContracts6.Repos.Notifications
}

extension GitHubContracts12.Repos {
    public typealias Pages = GitHubContracts6.Repos.Pages
}

extension GitHubContracts12.Repos {
    public typealias PlanningStatuses = GitHubContracts7.Repos.PlanningStatuses
}

extension GitHubContracts12.Repos {
    public typealias PrivateVulnerabilityReporting = GitHubContracts7.Repos.PrivateVulnerabilityReporting
}

extension GitHubContracts12.Repos {
    public typealias Properties = GitHubContracts7.Repos.Properties
}

extension GitHubContracts12.Repos {
    public typealias Pulls = GitHubContracts7.Repos.Pulls
}

extension GitHubContracts12.Repos {
    public typealias Readme = GitHubContracts7.Repos.Readme
}

extension GitHubContracts12.Repos {
    public typealias Releases = GitHubContracts7.Repos.Releases
}

extension GitHubContracts12.Repos {
    public typealias Rules = GitHubContracts7.Repos.Rules
}

extension GitHubContracts12.Repos {
    public typealias Rulesets = GitHubContracts7.Repos.Rulesets
}

extension GitHubContracts12.Repos {
    public typealias SecretScanning = GitHubContracts7.Repos.SecretScanning
}

extension GitHubContracts12.Repos {
    public typealias SecurityAdvisories = GitHubContracts7.Repos.SecurityAdvisories
}

extension GitHubContracts12.Repos {
    public typealias Stacks = GitHubContracts7.Repos.Stacks
}

extension GitHubContracts12.Repos {
    public typealias Stargazers = GitHubContracts7.Repos.Stargazers
}

extension GitHubContracts12.Repos {
    public typealias Stats = GitHubContracts7.Repos.Stats
}

extension GitHubContracts12.Repos {
    public typealias Statuses = GitHubContracts7.Repos.Statuses
}

extension GitHubContracts12.Repos {
    public typealias Subscribers = GitHubContracts7.Repos.Subscribers
}

extension GitHubContracts12.Repos {
    public typealias Subscription = GitHubContracts7.Repos.Subscription
}

extension GitHubContracts12.Repos {
    public typealias Tags = GitHubContracts7.Repos.Tags
}

extension GitHubContracts12.Repos {
    public typealias Tarball = GitHubContracts7.Repos.Tarball
}

extension GitHubContracts12.Repos {
    public typealias Teams = GitHubContracts7.Repos.Teams
}

extension GitHubContracts12.Repos {
    public typealias Topics = GitHubContracts7.Repos.Topics
}

extension GitHubContracts12.Repos {
    public typealias Traffic = GitHubContracts7.Repos.Traffic
}

extension GitHubContracts12.Repos {
    public typealias VulnerabilityAlerts = GitHubContracts7.Repos.VulnerabilityAlerts
}

extension GitHubContracts12.Repos {
    public typealias Zipball = GitHubContracts7.Repos.Zipball
}
