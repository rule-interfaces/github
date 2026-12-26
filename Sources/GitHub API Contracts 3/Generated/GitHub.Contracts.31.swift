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

extension GitHubContracts3.Orgs.SecretScanning {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CustomPatterns: CustomPatterns.Interface, Sendable {
        public protocol Interface {
            var dryRuns: GitHubContracts3.Orgs.SecretScanning.CustomPatterns.DryRuns { get }
            func list(
                org: Swift.String,
                _ query: GitHubContracts3.Orgs.SecretScanning.CustomPatterns.Request.ListQuery
            ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts3.Orgs.SecretScanning.CustomPatterns.Reply.ListHeaders, [GitHub.SecretScanningCustomPatternWithDryRun]>
            func create(
                org: Swift.String,
                _ request: GitHubContracts3.Orgs.SecretScanning.CustomPatterns.Request.Create
            ) async throws(GitHub.Failure) -> GitHubContracts3.Orgs.SecretScanning.CustomPatterns.Reply.Create
            func delete(org: Swift.String, _ request: GitHubContracts3.Orgs.SecretScanning.CustomPatterns.Request.Delete) async throws(GitHub.Failure)
            func update(
                org: Swift.String,
                patternId: Int64,
                _ request: GitHubContracts3.Orgs.SecretScanning.CustomPatterns.Request.Update
            ) async throws(GitHub.Failure) -> GitHub.SecretScanningCustomPattern
        }
    }
}

extension GitHubContracts3.Orgs.SecretScanning.CustomPatterns: HTTP.Interface {}

extension GitHubContracts3.Orgs.SecretScanning.CustomPatterns.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "orgs"
        \.org
        "secret-scanning/custom-patterns"
        HTTP.Query.form(GitHubContracts3.Orgs.SecretScanning.CustomPatterns.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, GitHubContracts3.Orgs.SecretScanning.CustomPatterns.Reply.ListHeaders>,
                HTTP.Reply.JSON<[GitHub.SecretScanningCustomPatternWithDryRun].Codec>
            >,
            GitHub.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(GitHubContracts3.Orgs.SecretScanning.CustomPatterns.Reply.ListHeaders.self), HTTP.Reply.JSON([GitHub.SecretScanningCustomPatternWithDryRun].coder)),
            or: GitHub.Failure.refusal
        )
    }
}

extension GitHubContracts3.Orgs.SecretScanning.CustomPatterns.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "orgs"
        \.org
        "secret-scanning/custom-patterns"
        HTTP.Body.json(GitHubContracts3.Orgs.SecretScanning.CustomPatterns.Request.Create.self)
    }
}

extension GitHubContracts3.Orgs.SecretScanning.CustomPatterns.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "orgs"
        \.org
        "secret-scanning/custom-patterns"
        HTTP.Body.json(GitHubContracts3.Orgs.SecretScanning.CustomPatterns.Request.Delete.self)
    }
}

extension GitHubContracts3.Orgs.SecretScanning.CustomPatterns.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "orgs"
        \.org
        "secret-scanning/custom-patterns"
        \.patternId
        HTTP.Body.json(GitHubContracts3.Orgs.SecretScanning.CustomPatterns.Request.Update.self)
    }
}

extension GitHubContracts3.Orgs.SecretScanning.CustomPatterns {
    public enum Request {}
}

extension GitHubContracts3.Orgs.SecretScanning.CustomPatterns.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var state: GitHubContracts3.Orgs.SecretScanning.CustomPatterns.Request.ListQuery.State?
        public var pushProtection: GitHubContracts3.Orgs.SecretScanning.CustomPatterns.Request.ListQuery.PushProtection?
        public var dryRunStatus: GitHubContracts3.Orgs.SecretScanning.CustomPatterns.Request.ListQuery.DryRunStatus?
        public var sort: GitHubContracts3.Orgs.SecretScanning.CustomPatterns.Request.ListQuery.Sort?
        public var direction: GitHubContracts3.Orgs.SecretScanning.CustomPatterns.Request.ListQuery.Direction?
        public var before: Swift.String?
        public var after: Swift.String?

        public init(
            state: GitHubContracts3.Orgs.SecretScanning.CustomPatterns.Request.ListQuery.State? = nil,
            pushProtection: GitHubContracts3.Orgs.SecretScanning.CustomPatterns.Request.ListQuery.PushProtection? = nil,
            dryRunStatus: GitHubContracts3.Orgs.SecretScanning.CustomPatterns.Request.ListQuery.DryRunStatus? = nil,
            sort: GitHubContracts3.Orgs.SecretScanning.CustomPatterns.Request.ListQuery.Sort? = nil,
            direction: GitHubContracts3.Orgs.SecretScanning.CustomPatterns.Request.ListQuery.Direction? = nil,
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

extension GitHubContracts3.Orgs.SecretScanning.CustomPatterns.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var patterns: [GitHub.SecretScanningCustomPatternToCreate]

        public init(patterns: [GitHub.SecretScanningCustomPatternToCreate]) {
            self.patterns = patterns
        }
    }
}

extension GitHubContracts3.Orgs.SecretScanning.CustomPatterns.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var patterns: [GitHub.SecretScanningCustomPatternToDelete]
        public var postDeleteAction: GitHubContracts3.Orgs.SecretScanning.CustomPatterns.Request.Delete.PostDeleteAction?

        public init(patterns: [GitHub.SecretScanningCustomPatternToDelete], postDeleteAction: GitHubContracts3.Orgs.SecretScanning.CustomPatterns.Request.Delete.PostDeleteAction? = nil) {
            self.patterns = patterns
            self.postDeleteAction = postDeleteAction
        }
    }
}

extension GitHubContracts3.Orgs.SecretScanning.CustomPatterns.Request {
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

extension GitHubContracts3.Orgs.SecretScanning.CustomPatterns {
    public enum Reply {}
}

extension GitHubContracts3.Orgs.SecretScanning.CustomPatterns.Reply {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}

extension GitHubContracts3.Orgs.SecretScanning.CustomPatterns.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var createdPatterns: [GitHub.SecretScanningCustomPattern]?

        public init(createdPatterns: [GitHub.SecretScanningCustomPattern]? = nil) {
            self.createdPatterns = createdPatterns
        }
    }
}

extension GitHubContracts3.Orgs.SecretScanning.CustomPatterns.Request.ListQuery.State {
    public var description: Swift.String { rawValue }
}

extension GitHubContracts3.Orgs.SecretScanning.CustomPatterns.Request.ListQuery.PushProtection {
    public var description: Swift.String { rawValue }
}

extension GitHubContracts3.Orgs.SecretScanning.CustomPatterns.Request.ListQuery.DryRunStatus {
    public var description: Swift.String { rawValue }
}

extension GitHubContracts3.Orgs.SecretScanning.CustomPatterns.Request.ListQuery.Sort {
    public var description: Swift.String { rawValue }
}

extension GitHubContracts3.Orgs.SecretScanning.CustomPatterns.Request.ListQuery.Direction {
    public var description: Swift.String { rawValue }
}

extension GitHubContracts3.Orgs.SecretScanning.CustomPatterns.Request.ListQuery {
    public enum State: Swift.String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case published
        case unpublished
    }
}

extension GitHubContracts3.Orgs.SecretScanning.CustomPatterns.Request.ListQuery {
    public enum PushProtection: Swift.String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case enabled
        case disabled
    }
}

extension GitHubContracts3.Orgs.SecretScanning.CustomPatterns.Request.ListQuery {
    public enum DryRunStatus: Swift.String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case pending
        case inProgress = "in_progress"
        case completed
        case failed
        case cancelled
    }
}

extension GitHubContracts3.Orgs.SecretScanning.CustomPatterns.Request.ListQuery {
    public enum Sort: Swift.String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case created
        case updated
        case name
    }
}

extension GitHubContracts3.Orgs.SecretScanning.CustomPatterns.Request.ListQuery {
    public enum Direction: Swift.String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension GitHubContracts3.Orgs.SecretScanning.CustomPatterns.Reply.ListHeaders {
    public static var names: [Swift.String] { ["Link"] }
    public static var lists: [Swift.String] { [] }
    public static var prefixes: [Swift.String] { [] }

    public init(values: Values, prefixed: [Swift.String: [Swift.String: Swift.String]]) {
        self.init(link: values.link)
    }

    public var values: Values { .init(link: link) }

    public var prefixed: [Swift.String: [Swift.String: Swift.String]] { [:] }
}

extension GitHubContracts3.Orgs.SecretScanning.CustomPatterns.Reply.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Link")
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}

extension GitHubContracts3.Orgs.SecretScanning.CustomPatterns.Request.Delete.PostDeleteAction {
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

extension GitHubContracts3.Orgs.SecretScanning.CustomPatterns.Request.Delete {
    public enum PostDeleteAction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case deleteAlerts
        case resolveAlerts
        case other(Swift.String)
    }
}
