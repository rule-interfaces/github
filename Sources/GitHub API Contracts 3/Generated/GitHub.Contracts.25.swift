import Coder_Macros
public import Form
public import Form_Macros
public import GitHub
public import GitHub_Types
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

extension GitHubContracts3.Orgs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Repos: Repos.Interface, Sendable {
        public protocol Interface {
            func list(
                org: Swift.String,
                _ query: GitHubContracts3.Orgs.Repos.Request.ListQuery
            ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts3.Orgs.Repos.Reply.ListHeaders, [GitHub.MinimalRepository]>
            func create(
                org: Swift.String,
                _ request: GitHubContracts3.Orgs.Repos.Request.Create
            ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts3.Orgs.Repos.Reply.CreateHeaders, GitHub.FullRepository>
        }
    }
}

extension GitHubContracts3.Orgs.Repos: HTTP.Interface {}

extension GitHubContracts3.Orgs.Repos.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "orgs"
        \.org
        "repos"
        HTTP.Query.form(GitHubContracts3.Orgs.Repos.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, GitHubContracts3.Orgs.Repos.Reply.ListHeaders>, HTTP.Reply.JSON<[GitHub.MinimalRepository].Codec>>,
            GitHub.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(GitHubContracts3.Orgs.Repos.Reply.ListHeaders.self), HTTP.Reply.JSON([GitHub.MinimalRepository].coder)), or: GitHub.Failure.refusal)
    }
}

extension GitHubContracts3.Orgs.Repos.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "orgs"
        \.org
        "repos"
        HTTP.Body.json(GitHubContracts3.Orgs.Repos.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, GitHubContracts3.Orgs.Repos.Reply.CreateHeaders>, HTTP.Reply.JSON<GitHub.FullRepository.Codec>>,
            GitHub.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(GitHubContracts3.Orgs.Repos.Reply.CreateHeaders.self), HTTP.Reply.JSON(GitHub.FullRepository.coder)), or: GitHub.Failure.refusal)
    }
}

extension GitHubContracts3.Orgs.Repos {
    public enum Request {}
}

extension GitHubContracts3.Orgs.Repos.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var type: GitHubContracts3.Orgs.Repos.Request.ListQuery.TypeValue?
        public var sort: GitHubContracts3.Orgs.Repos.Request.ListQuery.Sort?
        public var direction: GitHubContracts3.Orgs.Repos.Request.ListQuery.Direction?
        public var perPage: Int64?
        public var page: Int64?

        public init(
            type: GitHubContracts3.Orgs.Repos.Request.ListQuery.TypeValue? = nil,
            sort: GitHubContracts3.Orgs.Repos.Request.ListQuery.Sort? = nil,
            direction: GitHubContracts3.Orgs.Repos.Request.ListQuery.Direction? = nil,
            perPage: Int64? = nil,
            page: Int64? = nil
        ) {
            self.type = type
            self.sort = sort
            self.direction = direction
            self.perPage = perPage
            self.page = page
        }
    }
}

extension GitHubContracts3.Orgs.Repos.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: Swift.String
        public var description: Swift.String?
        public var homepage: Swift.String?
        public var `private`: Bool?
        public var visibility: GitHubContracts3.Orgs.Repos.Request.Create.Visibility?
        public var hasIssues: Bool?
        public var hasProjects: Bool?
        public var hasWiki: Bool?
        public var hasDownloads: Bool?
        public var isTemplate: Bool?
        public var teamId: Int64?
        public var autoInit: Bool?
        public var gitignoreTemplate: Swift.String?
        public var licenseTemplate: Swift.String?
        public var allowSquashMerge: Bool?
        public var allowMergeCommit: Bool?
        public var allowRebaseMerge: Bool?
        public var allowAutoMerge: Bool?
        public var deleteBranchOnMerge: Bool?
        public var useSquashPrTitleAsDefault: Bool?
        public var squashMergeCommitTitle: GitHubContracts3.Orgs.Repos.Request.Create.SquashMergeCommitTitle?
        public var squashMergeCommitMessage: GitHubContracts3.Orgs.Repos.Request.Create.SquashMergeCommitMessage?
        public var mergeCommitTitle: GitHubContracts3.Orgs.Repos.Request.Create.MergeCommitTitle?
        public var mergeCommitMessage: GitHubContracts3.Orgs.Repos.Request.Create.MergeCommitMessage?
        public var hashAlgorithm: GitHubContracts3.Orgs.Repos.Request.Create.HashAlgorithm?
        public var customProperties: JSON?

        public init(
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
        ) {
            self.name = name
            self.description = description
            self.homepage = homepage
            self.`private` = `private`
            self.visibility = visibility
            self.hasIssues = hasIssues
            self.hasProjects = hasProjects
            self.hasWiki = hasWiki
            self.hasDownloads = hasDownloads
            self.isTemplate = isTemplate
            self.teamId = teamId
            self.autoInit = autoInit
            self.gitignoreTemplate = gitignoreTemplate
            self.licenseTemplate = licenseTemplate
            self.allowSquashMerge = allowSquashMerge
            self.allowMergeCommit = allowMergeCommit
            self.allowRebaseMerge = allowRebaseMerge
            self.allowAutoMerge = allowAutoMerge
            self.deleteBranchOnMerge = deleteBranchOnMerge
            self.useSquashPrTitleAsDefault = useSquashPrTitleAsDefault
            self.squashMergeCommitTitle = squashMergeCommitTitle
            self.squashMergeCommitMessage = squashMergeCommitMessage
            self.mergeCommitTitle = mergeCommitTitle
            self.mergeCommitMessage = mergeCommitMessage
            self.hashAlgorithm = hashAlgorithm
            self.customProperties = customProperties
        }
    }
}

extension GitHubContracts3.Orgs.Repos {
    public enum Reply {}
}

extension GitHubContracts3.Orgs.Repos.Reply {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}

extension GitHubContracts3.Orgs.Repos.Reply {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var location: Swift.String?

        public init(location: Swift.String? = nil) {
            self.location = location
        }
    }
}

extension GitHubContracts3.Orgs.Repos.Request.ListQuery.TypeValue {
    public var description: Swift.String { rawValue }
}

extension GitHubContracts3.Orgs.Repos.Request.ListQuery.Sort {
    public var description: Swift.String { rawValue }
}

extension GitHubContracts3.Orgs.Repos.Request.ListQuery.Direction {
    public var description: Swift.String { rawValue }
}

extension GitHubContracts3.Orgs.Repos.Request.ListQuery {
    public enum TypeValue: Swift.String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case all
        case `public`
        case `private`
        case forks
        case sources
        case member
    }
}

extension GitHubContracts3.Orgs.Repos.Request.ListQuery {
    public enum Sort: Swift.String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case created
        case updated
        case pushed
        case fullName = "full_name"
    }
}

extension GitHubContracts3.Orgs.Repos.Request.ListQuery {
    public enum Direction: Swift.String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension GitHubContracts3.Orgs.Repos.Reply.ListHeaders {
    public static var names: [Swift.String] { ["Link"] }
    public static var lists: [Swift.String] { [] }
    public static var prefixes: [Swift.String] { [] }

    public init(values: Values, prefixed: [Swift.String: [Swift.String: Swift.String]]) {
        self.init(link: values.link)
    }

    public var values: Values { .init(link: link) }

    public var prefixed: [Swift.String: [Swift.String: Swift.String]] { [:] }
}

extension GitHubContracts3.Orgs.Repos.Reply.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Link")
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}

extension GitHubContracts3.Orgs.Repos.Request.Create.Visibility {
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

extension GitHubContracts3.Orgs.Repos.Request.Create.SquashMergeCommitTitle {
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

extension GitHubContracts3.Orgs.Repos.Request.Create.SquashMergeCommitMessage {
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

extension GitHubContracts3.Orgs.Repos.Request.Create.MergeCommitTitle {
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

extension GitHubContracts3.Orgs.Repos.Request.Create.MergeCommitMessage {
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

extension GitHubContracts3.Orgs.Repos.Request.Create.HashAlgorithm {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "sha1": .sha1
            case "sha256": .sha256
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .sha1: "sha1"
        case .sha256: "sha256"
        case .other(let value): value
        }
    }
}

extension GitHubContracts3.Orgs.Repos.Request.Create {
    public enum Visibility: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `public`
        case `private`
        case other(Swift.String)
    }
}

extension GitHubContracts3.Orgs.Repos.Request.Create {
    public enum SquashMergeCommitTitle: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case prTitle
        case commitOrPrTitle
        case other(Swift.String)
    }
}

extension GitHubContracts3.Orgs.Repos.Request.Create {
    public enum SquashMergeCommitMessage: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case prBody
        case commitMessages
        case blank
        case other(Swift.String)
    }
}

extension GitHubContracts3.Orgs.Repos.Request.Create {
    public enum MergeCommitTitle: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case prTitle
        case mergeMessage
        case other(Swift.String)
    }
}

extension GitHubContracts3.Orgs.Repos.Request.Create {
    public enum MergeCommitMessage: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case prBody
        case prTitle
        case blank
        case other(Swift.String)
    }
}

extension GitHubContracts3.Orgs.Repos.Request.Create {
    public enum HashAlgorithm: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case sha1
        case sha256
        case other(Swift.String)
    }
}

extension GitHubContracts3.Orgs.Repos.Reply.CreateHeaders {
    public static var names: [Swift.String] { ["Location"] }
    public static var lists: [Swift.String] { [] }
    public static var prefixes: [Swift.String] { [] }

    public init(values: Values, prefixed: [Swift.String: [Swift.String: Swift.String]]) {
        self.init(location: values.location)
    }

    public var values: Values { .init(location: location) }

    public var prefixed: [Swift.String: [Swift.String: Swift.String]] { [:] }
}

extension GitHubContracts3.Orgs.Repos.Reply.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Location")
        public var location: Swift.String?

        public init(location: Swift.String? = nil) {
            self.location = location
        }
    }
}
