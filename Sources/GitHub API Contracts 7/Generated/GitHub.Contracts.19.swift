import Coder_Macros
public import Form
public import Form_Macros
public import GitHub
public import GitHub_Types
public import GitHub_Types_1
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

extension GitHubContracts7.Repos {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Pulls: Pulls.Interface, Sendable {
        public protocol Interface {
            var comments: GitHubContracts7.Repos.Pulls.Comments { get }
            var artifacts: GitHubContracts7.Repos.Pulls.Artifacts { get }
            var commits: GitHubContracts7.Repos.Pulls.Commits { get }
            var files: GitHubContracts7.Repos.Pulls.Files { get }
            var merge: GitHubContracts7.Repos.Pulls.Merge { get }
            var mergeAsync: GitHubContracts7.Repos.Pulls.MergeAsync { get }
            var requestedReviewers: GitHubContracts7.Repos.Pulls.RequestedReviewers { get }
            var reviews: GitHubContracts7.Repos.Pulls.Reviews { get }
            var updateBranch: GitHubContracts7.Repos.Pulls.UpdateBranch { get }
            func list(
                owner: Swift.String,
                repo: Swift.String,
                _ query: GitHubContracts7.Repos.Pulls.Request.ListQuery
            ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts7.Repos.Pulls.Reply.ListHeaders, [GitHub.PullRequestSimple]>
            func create(
                owner: Swift.String,
                repo: Swift.String,
                _ request: GitHubContracts7.Repos.Pulls.Request.Create
            ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts7.Repos.Pulls.Reply.CreateHeaders, GitHub.PullRequest>
            func get(owner: Swift.String, repo: Swift.String, pullNumber: Int64) async throws(GitHub.Failure) -> GitHub.PullRequest
            func update(owner: Swift.String, repo: Swift.String, pullNumber: Int64, _ request: GitHubContracts7.Repos.Pulls.Request.Update) async throws(GitHub.Failure) -> GitHub.PullRequest
            func codespaces(
                owner: Swift.String,
                repo: Swift.String,
                pullNumber: Int64,
                _ request: GitHubContracts7.Repos.Pulls.Request.Codespaces
            ) async throws(GitHub.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, GitHub.Codespace>
            func copilotCodeReview(
                owner: Swift.String,
                repo: Swift.String,
                pullNumber: Int64,
                _ request: GitHubContracts7.Repos.Pulls.Request.CopilotCodeReview
            ) async throws(GitHub.Failure) -> GitHub.CopilotCodeReviewRequest
        }
    }
}

extension GitHubContracts7.Repos.Pulls: HTTP.Interface {}

extension GitHubContracts7.Repos.Pulls.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "repos"
        \.owner
        \.repo
        "pulls"
        HTTP.Query.form(GitHubContracts7.Repos.Pulls.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, GitHubContracts7.Repos.Pulls.Reply.ListHeaders>, HTTP.Reply.JSON<[GitHub.PullRequestSimple].Codec>>,
            GitHub.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(GitHubContracts7.Repos.Pulls.Reply.ListHeaders.self), HTTP.Reply.JSON([GitHub.PullRequestSimple].coder)), or: GitHub.Failure.refusal)
    }
}

extension GitHubContracts7.Repos.Pulls.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "repos"
        \.owner
        \.repo
        "pulls"
        HTTP.Body.json(GitHubContracts7.Repos.Pulls.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, GitHubContracts7.Repos.Pulls.Reply.CreateHeaders>, HTTP.Reply.JSON<GitHub.PullRequest.Codec>>, GitHub.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(GitHubContracts7.Repos.Pulls.Reply.CreateHeaders.self), HTTP.Reply.JSON(GitHub.PullRequest.coder)), or: GitHub.Failure.refusal)
    }
}

extension GitHubContracts7.Repos.Pulls.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("repos/{}/{}/pulls/comments")
        "repos"
        \.owner
        \.repo
        "pulls"
        \.pullNumber
    }
}

extension GitHubContracts7.Repos.Pulls.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "repos"
        \.owner
        \.repo
        "pulls"
        \.pullNumber
        HTTP.Body.json(GitHubContracts7.Repos.Pulls.Request.Update.self)
    }
}

extension GitHubContracts7.Repos.Pulls.Codespaces: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "repos"
        \.owner
        \.repo
        "pulls"
        \.pullNumber
        "codespaces"
        HTTP.Body.json(GitHubContracts7.Repos.Pulls.Request.Codespaces.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<GitHub.Codespace.Codec>>, GitHub.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(GitHub.Codespace.coder)), or: GitHub.Failure.refusal)
    }
}

extension GitHubContracts7.Repos.Pulls.CopilotCodeReview: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "repos"
        \.owner
        \.repo
        "pulls"
        \.pullNumber
        "copilot-code-review"
        HTTP.Body.json(GitHubContracts7.Repos.Pulls.Request.CopilotCodeReview.self)
    }
}

extension GitHubContracts7.Repos.Pulls {
    public enum Request {}
}

extension GitHubContracts7.Repos.Pulls.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var state: GitHubContracts7.Repos.Pulls.Request.ListQuery.State?
        public var head: Swift.String?
        public var base: Swift.String?
        public var sort: GitHubContracts7.Repos.Pulls.Request.ListQuery.Sort?
        public var direction: GitHubContracts7.Repos.Pulls.Request.ListQuery.Direction?
        public var perPage: Int64?
        public var page: Int64?

        public init(
            state: GitHubContracts7.Repos.Pulls.Request.ListQuery.State? = nil,
            head: Swift.String? = nil,
            base: Swift.String? = nil,
            sort: GitHubContracts7.Repos.Pulls.Request.ListQuery.Sort? = nil,
            direction: GitHubContracts7.Repos.Pulls.Request.ListQuery.Direction? = nil,
            perPage: Int64? = nil,
            page: Int64? = nil
        ) {
            self.state = state
            self.head = head
            self.base = base
            self.sort = sort
            self.direction = direction
            self.perPage = perPage
            self.page = page
        }
    }
}

extension GitHubContracts7.Repos.Pulls.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var head: Swift.String
        public var base: Swift.String
        public var title: Swift.String?
        public var headRepo: Swift.String?
        public var body: Swift.String?
        public var maintainerCanModify: Bool?
        public var draft: Bool?
        public var issue: Int64?

        public init(
            head: Swift.String,
            base: Swift.String,
            title: Swift.String? = nil,
            headRepo: Swift.String? = nil,
            body: Swift.String? = nil,
            maintainerCanModify: Bool? = nil,
            draft: Bool? = nil,
            issue: Int64? = nil
        ) {
            self.head = head
            self.base = base
            self.title = title
            self.headRepo = headRepo
            self.body = body
            self.maintainerCanModify = maintainerCanModify
            self.draft = draft
            self.issue = issue
        }
    }
}

extension GitHubContracts7.Repos.Pulls.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var title: Swift.String?
        public var body: Swift.String?
        public var state: GitHubContracts7.Repos.Pulls.Request.Update.State?
        public var base: Swift.String?
        public var maintainerCanModify: Bool?

        public init(
            title: Swift.String? = nil,
            body: Swift.String? = nil,
            state: GitHubContracts7.Repos.Pulls.Request.Update.State? = nil,
            base: Swift.String? = nil,
            maintainerCanModify: Bool? = nil
        ) {
            self.title = title
            self.body = body
            self.state = state
            self.base = base
            self.maintainerCanModify = maintainerCanModify
        }
    }
}

extension GitHubContracts7.Repos.Pulls.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Codespaces: Hashable, Sendable, JSON.Coded {
        public var location: Swift.String?
        public var geo: GitHubContracts7.Repos.Pulls.Request.Codespaces.Geo?
        public var clientIp: Swift.String?
        public var machine: Swift.String?
        public var devcontainerPath: Swift.String?
        public var multiRepoPermissionsOptOut: Bool?
        public var workingDirectory: Swift.String?
        public var idleTimeoutMinutes: Int64?
        public var displayName: Swift.String?
        public var retentionPeriodMinutes: Int64?

        public init(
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
        ) {
            self.location = location
            self.geo = geo
            self.clientIp = clientIp
            self.machine = machine
            self.devcontainerPath = devcontainerPath
            self.multiRepoPermissionsOptOut = multiRepoPermissionsOptOut
            self.workingDirectory = workingDirectory
            self.idleTimeoutMinutes = idleTimeoutMinutes
            self.displayName = displayName
            self.retentionPeriodMinutes = retentionPeriodMinutes
        }
    }
}

extension GitHubContracts7.Repos.Pulls.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CopilotCodeReview: Hashable, Sendable, JSON.Coded {
        public var reviewEffort: Swift.String?

        public init(reviewEffort: Swift.String? = nil) {
            self.reviewEffort = reviewEffort
        }
    }
}

extension GitHubContracts7.Repos.Pulls {
    public enum Reply {}
}

extension GitHubContracts7.Repos.Pulls.Reply {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}

extension GitHubContracts7.Repos.Pulls.Reply {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var location: Swift.String?

        public init(location: Swift.String? = nil) {
            self.location = location
        }
    }
}

extension GitHubContracts7.Repos.Pulls.Request.ListQuery.State {
    public var description: Swift.String { rawValue }
}

extension GitHubContracts7.Repos.Pulls.Request.ListQuery.Sort {
    public var description: Swift.String { rawValue }
}

extension GitHubContracts7.Repos.Pulls.Request.ListQuery.Direction {
    public var description: Swift.String { rawValue }
}

extension GitHubContracts7.Repos.Pulls.Request.ListQuery {
    public enum State: Swift.String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case open
        case closed
        case all
    }
}

extension GitHubContracts7.Repos.Pulls.Request.ListQuery {
    public enum Sort: Swift.String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case created
        case updated
        case popularity
        case longRunning = "long-running"
    }
}

extension GitHubContracts7.Repos.Pulls.Request.ListQuery {
    public enum Direction: Swift.String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension GitHubContracts7.Repos.Pulls.Reply.ListHeaders {
    public static var names: [Swift.String] { ["Link"] }
    public static var lists: [Swift.String] { [] }
    public static var prefixes: [Swift.String] { [] }

    public init(values: Values, prefixed: [Swift.String: [Swift.String: Swift.String]]) {
        self.init(link: values.link)
    }

    public var values: Values { .init(link: link) }

    public var prefixed: [Swift.String: [Swift.String: Swift.String]] { [:] }
}

extension GitHubContracts7.Repos.Pulls.Reply.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Link")
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}

extension GitHubContracts7.Repos.Pulls.Reply.CreateHeaders {
    public static var names: [Swift.String] { ["Location"] }
    public static var lists: [Swift.String] { [] }
    public static var prefixes: [Swift.String] { [] }

    public init(values: Values, prefixed: [Swift.String: [Swift.String: Swift.String]]) {
        self.init(location: values.location)
    }

    public var values: Values { .init(location: location) }

    public var prefixed: [Swift.String: [Swift.String: Swift.String]] { [:] }
}

extension GitHubContracts7.Repos.Pulls.Reply.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Location")
        public var location: Swift.String?

        public init(location: Swift.String? = nil) {
            self.location = location
        }
    }
}

extension GitHubContracts7.Repos.Pulls.Request.Update.State {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "open": .open
            case "closed": .closed
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .open: "open"
        case .closed: "closed"
        case .other(let value): value
        }
    }
}

extension GitHubContracts7.Repos.Pulls.Request.Update {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case open
        case closed
        case other(Swift.String)
    }
}

extension GitHubContracts7.Repos.Pulls.Request.Codespaces.Geo {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "EuropeWest": .europeWest
            case "SoutheastAsia": .southeastAsia
            case "UsEast": .usEast
            case "UsWest": .usWest
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .europeWest: "EuropeWest"
        case .southeastAsia: "SoutheastAsia"
        case .usEast: "UsEast"
        case .usWest: "UsWest"
        case .other(let value): value
        }
    }
}

extension GitHubContracts7.Repos.Pulls.Request.Codespaces {
    public enum Geo: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case europeWest
        case southeastAsia
        case usEast
        case usWest
        case other(Swift.String)
    }
}
