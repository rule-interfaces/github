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

extension GitHubContracts7.Repos.SecretScanning {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CustomPatterns: CustomPatterns.Interface, Sendable {
        public protocol Interface {
            var dryRuns: GitHubContracts7.Repos.SecretScanning.CustomPatterns.DryRuns { get }
            func list(
                owner: Swift.String,
                repo: Swift.String,
                _ query: GitHubContracts7.Repos.SecretScanning.CustomPatterns.Request.ListQuery
            ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts7.Repos.SecretScanning.CustomPatterns.Reply.ListHeaders, [GitHub.SecretScanningCustomPatternWithDryRun]>
            func create(
                owner: Swift.String,
                repo: Swift.String,
                _ request: GitHubContracts7.Repos.SecretScanning.CustomPatterns.Request.Create
            ) async throws(GitHub.Failure) -> GitHubContracts7.Repos.SecretScanning.CustomPatterns.Reply.Create
            func delete(owner: Swift.String, repo: Swift.String, _ request: GitHubContracts7.Repos.SecretScanning.CustomPatterns.Request.Delete) async throws(GitHub.Failure)
            func update(
                owner: Swift.String,
                repo: Swift.String,
                patternId: Int64,
                _ request: GitHubContracts7.Repos.SecretScanning.CustomPatterns.Request.Update
            ) async throws(GitHub.Failure) -> GitHub.SecretScanningCustomPattern
        }
    }
}

extension GitHubContracts7.Repos.SecretScanning.CustomPatterns: HTTP.Interface {}

extension GitHubContracts7.Repos.SecretScanning.CustomPatterns.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "repos"
        \.owner
        \.repo
        "secret-scanning/custom-patterns"
        HTTP.Query.form(GitHubContracts7.Repos.SecretScanning.CustomPatterns.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, GitHubContracts7.Repos.SecretScanning.CustomPatterns.Reply.ListHeaders>,
                HTTP.Reply.JSON<[GitHub.SecretScanningCustomPatternWithDryRun].Codec>
            >,
            GitHub.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(GitHubContracts7.Repos.SecretScanning.CustomPatterns.Reply.ListHeaders.self), HTTP.Reply.JSON([GitHub.SecretScanningCustomPatternWithDryRun].coder)),
            or: GitHub.Failure.refusal
        )
    }
}

extension GitHubContracts7.Repos.SecretScanning.CustomPatterns.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "repos"
        \.owner
        \.repo
        "secret-scanning/custom-patterns"
        HTTP.Body.json(GitHubContracts7.Repos.SecretScanning.CustomPatterns.Request.Create.self)
    }
}

extension GitHubContracts7.Repos.SecretScanning.CustomPatterns.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "repos"
        \.owner
        \.repo
        "secret-scanning/custom-patterns"
        HTTP.Body.json(GitHubContracts7.Repos.SecretScanning.CustomPatterns.Request.Delete.self)
    }
}

extension GitHubContracts7.Repos.SecretScanning.CustomPatterns.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "repos"
        \.owner
        \.repo
        "secret-scanning/custom-patterns"
        \.patternId
        HTTP.Body.json(GitHubContracts7.Repos.SecretScanning.CustomPatterns.Request.Update.self)
    }
}

extension GitHubContracts7.Repos.SecretScanning.CustomPatterns {
    public enum Request {}
}

extension GitHubContracts7.Repos.SecretScanning.CustomPatterns.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var state: GitHubContracts7.Repos.SecretScanning.CustomPatterns.Request.ListQuery.State?
        public var pushProtection: GitHubContracts7.Repos.SecretScanning.CustomPatterns.Request.ListQuery.PushProtection?
        public var dryRunStatus: GitHubContracts7.Repos.SecretScanning.CustomPatterns.Request.ListQuery.DryRunStatus?
        public var sort: GitHubContracts7.Repos.SecretScanning.CustomPatterns.Request.ListQuery.Sort?
        public var direction: GitHubContracts7.Repos.SecretScanning.CustomPatterns.Request.ListQuery.Direction?
        public var before: Swift.String?
        public var after: Swift.String?

        public init(
            state: GitHubContracts7.Repos.SecretScanning.CustomPatterns.Request.ListQuery.State? = nil,
            pushProtection: GitHubContracts7.Repos.SecretScanning.CustomPatterns.Request.ListQuery.PushProtection? = nil,
            dryRunStatus: GitHubContracts7.Repos.SecretScanning.CustomPatterns.Request.ListQuery.DryRunStatus? = nil,
            sort: GitHubContracts7.Repos.SecretScanning.CustomPatterns.Request.ListQuery.Sort? = nil,
            direction: GitHubContracts7.Repos.SecretScanning.CustomPatterns.Request.ListQuery.Direction? = nil,
            before: Swift.String? = nil,
            after: Swift.String? = nil
        ) {
            self.state = state
            self.pushProtection = pushProtection
            self.dryRunStatus = dryRunStatus
            self.sort = sort
            self.direction = direction
            self.before = before
            self.after = after
        }
    }
}

extension GitHubContracts7.Repos.SecretScanning.CustomPatterns.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var patterns: [GitHub.SecretScanningCustomPatternToCreate]

        public init(patterns: [GitHub.SecretScanningCustomPatternToCreate]) {
            self.patterns = patterns
        }
    }
}

extension GitHubContracts7.Repos.SecretScanning.CustomPatterns.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var patterns: [GitHub.SecretScanningCustomPatternToDelete]
        public var postDeleteAction: GitHubContracts7.Repos.SecretScanning.CustomPatterns.Request.Delete.PostDeleteAction?

        public init(patterns: [GitHub.SecretScanningCustomPatternToDelete], postDeleteAction: GitHubContracts7.Repos.SecretScanning.CustomPatterns.Request.Delete.PostDeleteAction? = nil) {
            self.patterns = patterns
            self.postDeleteAction = postDeleteAction
        }
    }
}

extension GitHubContracts7.Repos.SecretScanning.CustomPatterns.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var pattern: Swift.String?
        public var startDelimiter: Swift.String?
        public var endDelimiter: Swift.String?
        public var mustMatch: [Swift.String]?
        public var mustNotMatch: [Swift.String]?
        public var customPatternVersion: Swift.String?

        public init(
            pattern: Swift.String? = nil,
            startDelimiter: Swift.String? = nil,
            endDelimiter: Swift.String? = nil,
            mustMatch: [Swift.String]? = nil,
            mustNotMatch: [Swift.String]? = nil,
            customPatternVersion: Swift.String? = nil
        ) {
            self.pattern = pattern
            self.startDelimiter = startDelimiter
            self.endDelimiter = endDelimiter
            self.mustMatch = mustMatch
            self.mustNotMatch = mustNotMatch
            self.customPatternVersion = customPatternVersion
        }
    }
}

extension GitHubContracts7.Repos.SecretScanning.CustomPatterns {
    public enum Reply {}
}

extension GitHubContracts7.Repos.SecretScanning.CustomPatterns.Reply {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}

extension GitHubContracts7.Repos.SecretScanning.CustomPatterns.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var createdPatterns: [GitHub.SecretScanningCustomPattern]?

        public init(createdPatterns: [GitHub.SecretScanningCustomPattern]? = nil) {
            self.createdPatterns = createdPatterns
        }
    }
}

extension GitHubContracts7.Repos.SecretScanning.CustomPatterns.Request.ListQuery.State {
    public var description: Swift.String { rawValue }
}

extension GitHubContracts7.Repos.SecretScanning.CustomPatterns.Request.ListQuery.PushProtection {
    public var description: Swift.String { rawValue }
}

extension GitHubContracts7.Repos.SecretScanning.CustomPatterns.Request.ListQuery.DryRunStatus {
    public var description: Swift.String { rawValue }
}

extension GitHubContracts7.Repos.SecretScanning.CustomPatterns.Request.ListQuery.Sort {
    public var description: Swift.String { rawValue }
}

extension GitHubContracts7.Repos.SecretScanning.CustomPatterns.Request.ListQuery.Direction {
    public var description: Swift.String { rawValue }
}

extension GitHubContracts7.Repos.SecretScanning.CustomPatterns.Request.ListQuery {
    public enum State: Swift.String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case published
        case unpublished
    }
}

extension GitHubContracts7.Repos.SecretScanning.CustomPatterns.Request.ListQuery {
    public enum PushProtection: Swift.String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case enabled
        case disabled
    }
}

extension GitHubContracts7.Repos.SecretScanning.CustomPatterns.Request.ListQuery {
    public enum DryRunStatus: Swift.String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case pending
        case inProgress = "in_progress"
        case completed
        case failed
        case cancelled
    }
}

extension GitHubContracts7.Repos.SecretScanning.CustomPatterns.Request.ListQuery {
    public enum Sort: Swift.String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case created
        case updated
        case name
    }
}

extension GitHubContracts7.Repos.SecretScanning.CustomPatterns.Request.ListQuery {
    public enum Direction: Swift.String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension GitHubContracts7.Repos.SecretScanning.CustomPatterns.Reply.ListHeaders {
    public static var names: [Swift.String] { ["Link"] }
    public static var lists: [Swift.String] { [] }
    public static var prefixes: [Swift.String] { [] }

    public init(values: Values, prefixed: [Swift.String: [Swift.String: Swift.String]]) {
        self.init(link: values.link)
    }

    public var values: Values { .init(link: link) }

    public var prefixed: [Swift.String: [Swift.String: Swift.String]] { [:] }
}

extension GitHubContracts7.Repos.SecretScanning.CustomPatterns.Reply.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Link")
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}

extension GitHubContracts7.Repos.SecretScanning.CustomPatterns.Request.Delete.PostDeleteAction {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "delete_alerts": .deleteAlerts
            case "resolve_alerts": .resolveAlerts
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .deleteAlerts: "delete_alerts"
        case .resolveAlerts: "resolve_alerts"
        case .other(let value): value
        }
    }
}

extension GitHubContracts7.Repos.SecretScanning.CustomPatterns.Request.Delete {
    public enum PostDeleteAction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case deleteAlerts
        case resolveAlerts
        case other(Swift.String)
    }
}
