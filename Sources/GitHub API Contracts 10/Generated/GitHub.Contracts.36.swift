public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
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
public import IETF_RFC_3339
public import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension GitHubContracts10.User {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Repos: Repos.Interface, Sendable {
        public protocol Interface {
            func list(_ query: GitHubContracts10.User.Repos.Request.ListQuery) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts10.User.Repos.Reply.ListHeaders, [GitHub.Repository]>
            func create(
                _ request: GitHubContracts10.User.Repos.Request.Create
            ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts10.User.Repos.Reply.CreateHeaders, GitHub.FullRepository>
        }
    }
}

extension GitHubContracts10.User.Repos: HTTP.Interface {}

extension GitHubContracts10.User.Repos.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "user/repos"
        HTTP.Query.form(GitHubContracts10.User.Repos.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, GitHubContracts10.User.Repos.Reply.ListHeaders>, HTTP.Reply.JSON<[GitHub.Repository].Codec>>, GitHub.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(GitHubContracts10.User.Repos.Reply.ListHeaders.self), HTTP.Reply.JSON([GitHub.Repository].coder)), or: GitHub.Failure.refusal)
    }
}

extension GitHubContracts10.User.Repos.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "user/repos"
        HTTP.Body.json(GitHubContracts10.User.Repos.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, GitHubContracts10.User.Repos.Reply.CreateHeaders>, HTTP.Reply.JSON<GitHub.FullRepository.Codec>>,
            GitHub.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(GitHubContracts10.User.Repos.Reply.CreateHeaders.self), HTTP.Reply.JSON(GitHub.FullRepository.coder)), or: GitHub.Failure.refusal)
    }
}

extension GitHubContracts10.User.Repos {
    public enum Request {}
}

extension GitHubContracts10.User.Repos.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var visibility: GitHubContracts10.User.Repos.Request.ListQuery.Visibility?
        public var affiliation: Swift.String?
        public var type: GitHubContracts10.User.Repos.Request.ListQuery.TypeValue?
        public var sort: GitHubContracts10.User.Repos.Request.ListQuery.Sort?
        public var direction: GitHubContracts10.User.Repos.Request.ListQuery.Direction?
        public var perPage: Int64?
        public var page: Int64?
        public var since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var before: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            visibility: GitHubContracts10.User.Repos.Request.ListQuery.Visibility? = nil,
            affiliation: Swift.String? = nil,
            type: GitHubContracts10.User.Repos.Request.ListQuery.TypeValue? = nil,
            sort: GitHubContracts10.User.Repos.Request.ListQuery.Sort? = nil,
            direction: GitHubContracts10.User.Repos.Request.ListQuery.Direction? = nil,
            perPage: Int64? = nil,
            page: Int64? = nil,
            since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            before: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.visibility = visibility
            self.affiliation = affiliation
            self.type = type
            self.sort = sort
            self.direction = direction
            self.perPage = perPage
            self.page = page
            self.since = since
            self.before = before
        }
    }
}

extension GitHubContracts10.User.Repos.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: Swift.String
        public var description: Swift.String?
        public var homepage: Swift.String?
        public var `private`: Bool?
        public var hasIssues: Bool?
        public var hasProjects: Bool?
        public var hasWiki: Bool?
        public var hasDiscussions: Bool?
        public var teamId: Int64?
        public var autoInit: Bool?
        public var gitignoreTemplate: Swift.String?
        public var licenseTemplate: Swift.String?
        public var allowSquashMerge: Bool?
        public var allowMergeCommit: Bool?
        public var allowRebaseMerge: Bool?
        public var allowAutoMerge: Bool?
        public var deleteBranchOnMerge: Bool?
        public var squashMergeCommitTitle: GitHubContracts10.User.Repos.Request.Create.SquashMergeCommitTitle?
        public var squashMergeCommitMessage: GitHubContracts10.User.Repos.Request.Create.SquashMergeCommitMessage?
        public var mergeCommitTitle: GitHubContracts10.User.Repos.Request.Create.MergeCommitTitle?
        public var mergeCommitMessage: GitHubContracts10.User.Repos.Request.Create.MergeCommitMessage?
        public var hasDownloads: Bool?
        public var isTemplate: Bool?
        public var hashAlgorithm: GitHubContracts10.User.Repos.Request.Create.HashAlgorithm?

        public init(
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
        ) {
            self.name = name
            self.description = description
            self.homepage = homepage
            self.`private` = `private`
            self.hasIssues = hasIssues
            self.hasProjects = hasProjects
            self.hasWiki = hasWiki
            self.hasDiscussions = hasDiscussions
            self.teamId = teamId
            self.autoInit = autoInit
            self.gitignoreTemplate = gitignoreTemplate
            self.licenseTemplate = licenseTemplate
            self.allowSquashMerge = allowSquashMerge
            self.allowMergeCommit = allowMergeCommit
            self.allowRebaseMerge = allowRebaseMerge
            self.allowAutoMerge = allowAutoMerge
            self.deleteBranchOnMerge = deleteBranchOnMerge
            self.squashMergeCommitTitle = squashMergeCommitTitle
            self.squashMergeCommitMessage = squashMergeCommitMessage
            self.mergeCommitTitle = mergeCommitTitle
            self.mergeCommitMessage = mergeCommitMessage
            self.hasDownloads = hasDownloads
            self.isTemplate = isTemplate
            self.hashAlgorithm = hashAlgorithm
        }
    }
}

extension GitHubContracts10.User.Repos {
    public enum Reply {}
}

extension GitHubContracts10.User.Repos.Reply {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}

extension GitHubContracts10.User.Repos.Reply {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var location: Swift.String?

        public init(location: Swift.String? = nil) {
            self.location = location
        }
    }
}

extension GitHubContracts10.User.Repos.Request.ListQuery.Visibility {
    public var description: Swift.String { rawValue }
}

extension GitHubContracts10.User.Repos.Request.ListQuery.TypeValue {
    public var description: Swift.String { rawValue }
}

extension GitHubContracts10.User.Repos.Request.ListQuery.Sort {
    public var description: Swift.String { rawValue }
}

extension GitHubContracts10.User.Repos.Request.ListQuery.Direction {
    public var description: Swift.String { rawValue }
}

extension GitHubContracts10.User.Repos.Request.ListQuery {
    public enum Visibility: Swift.String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case all
        case `public`
        case `private`
    }
}

extension GitHubContracts10.User.Repos.Request.ListQuery {
    public enum TypeValue: Swift.String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case all
        case owner
        case `public`
        case `private`
        case member
    }
}

extension GitHubContracts10.User.Repos.Request.ListQuery {
    public enum Sort: Swift.String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case created
        case updated
        case pushed
        case fullName = "full_name"
    }
}

extension GitHubContracts10.User.Repos.Request.ListQuery {
    public enum Direction: Swift.String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension GitHubContracts10.User.Repos.Reply.ListHeaders {
    public static var names: [Swift.String] { ["Link"] }
    public static var lists: [Swift.String] { [] }
    public static var prefixes: [Swift.String] { [] }

    public init(values: Values, prefixed: [Swift.String: [Swift.String: Swift.String]]) {
        self.init(link: values.link)
    }

    public var values: Values { .init(link: link) }

    public var prefixed: [Swift.String: [Swift.String: Swift.String]] { [:] }
}

extension GitHubContracts10.User.Repos.Reply.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Link")
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}

extension GitHubContracts10.User.Repos.Request.Create.SquashMergeCommitTitle {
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

extension GitHubContracts10.User.Repos.Request.Create.SquashMergeCommitMessage {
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

extension GitHubContracts10.User.Repos.Request.Create.MergeCommitTitle {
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

extension GitHubContracts10.User.Repos.Request.Create.MergeCommitMessage {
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

extension GitHubContracts10.User.Repos.Request.Create.HashAlgorithm {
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

extension GitHubContracts10.User.Repos.Request.Create {
    public enum SquashMergeCommitTitle: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case prTitle
        case commitOrPrTitle
        case other(Swift.String)
    }
}

extension GitHubContracts10.User.Repos.Request.Create {
    public enum SquashMergeCommitMessage: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case prBody
        case commitMessages
        case blank
        case other(Swift.String)
    }
}

extension GitHubContracts10.User.Repos.Request.Create {
    public enum MergeCommitTitle: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case prTitle
        case mergeMessage
        case other(Swift.String)
    }
}

extension GitHubContracts10.User.Repos.Request.Create {
    public enum MergeCommitMessage: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case prBody
        case prTitle
        case blank
        case other(Swift.String)
    }
}

extension GitHubContracts10.User.Repos.Request.Create {
    public enum HashAlgorithm: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case sha1
        case sha256
        case other(Swift.String)
    }
}

extension GitHubContracts10.User.Repos.Reply.CreateHeaders {
    public static var names: [Swift.String] { ["Location"] }
    public static var lists: [Swift.String] { [] }
    public static var prefixes: [Swift.String] { [] }

    public init(values: Values, prefixed: [Swift.String: [Swift.String: Swift.String]]) {
        self.init(location: values.location)
    }

    public var values: Values { .init(location: location) }

    public var prefixed: [Swift.String: [Swift.String: Swift.String]] { [:] }
}

extension GitHubContracts10.User.Repos.Reply.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Location")
        public var location: Swift.String?

        public init(location: Swift.String? = nil) {
            self.location = location
        }
    }
}
