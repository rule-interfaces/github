public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import GitHub
public import GitHub_Types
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

extension GitHubContracts8.Agents.Repos.Pulls {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AgentMerge: AgentMerge.Interface, Sendable {
        public protocol Interface {
            func get(
                owner: Swift.String,
                repo: Swift.String,
                pullNumber: Int64
            ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts8.Agents.Repos.Pulls.AgentMerge.Reply.GetHeaders, GitHubContracts8.Agents.Repos.Pulls.AgentMerge.Reply.Get>
            func replace(
                owner: Swift.String,
                repo: Swift.String,
                pullNumber: Int64,
                _ request: GitHubContracts8.Agents.Repos.Pulls.AgentMerge.Request.Replace
            ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts8.Agents.Repos.Pulls.AgentMerge.Reply.ReplaceHeaders, GitHubContracts8.Agents.Repos.Pulls.AgentMerge.Reply.Replace>
            func delete(
                owner: Swift.String,
                repo: Swift.String,
                pullNumber: Int64
            ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts8.Agents.Repos.Pulls.AgentMerge.Reply.DeleteHeaders, HTTP.Reply.Nothing>
        }
    }
}

extension GitHubContracts8.Agents.Repos.Pulls.AgentMerge: HTTP.Interface {}

extension GitHubContracts8.Agents.Repos.Pulls.AgentMerge.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "agents/repos"
        \.owner
        \.repo
        "pulls"
        \.pullNumber
        "agent-merge"
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, GitHubContracts8.Agents.Repos.Pulls.AgentMerge.Reply.GetHeaders>,
                HTTP.Reply.JSON<GitHubContracts8.Agents.Repos.Pulls.AgentMerge.Reply.Get.Codec>
            >,
            GitHub.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(GitHubContracts8.Agents.Repos.Pulls.AgentMerge.Reply.GetHeaders.self), HTTP.Reply.JSON(GitHubContracts8.Agents.Repos.Pulls.AgentMerge.Reply.Get.coder)),
            or: GitHub.Failure.refusal
        )
    }
}

extension GitHubContracts8.Agents.Repos.Pulls.AgentMerge.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "agents/repos"
        \.owner
        \.repo
        "pulls"
        \.pullNumber
        "agent-merge"
        HTTP.Body.json(GitHubContracts8.Agents.Repos.Pulls.AgentMerge.Request.Replace.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, GitHubContracts8.Agents.Repos.Pulls.AgentMerge.Reply.ReplaceHeaders>,
                HTTP.Reply.JSON<GitHubContracts8.Agents.Repos.Pulls.AgentMerge.Reply.Replace.Codec>
            >,
            GitHub.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(GitHubContracts8.Agents.Repos.Pulls.AgentMerge.Reply.ReplaceHeaders.self),
                HTTP.Reply.JSON(GitHubContracts8.Agents.Repos.Pulls.AgentMerge.Reply.Replace.coder)
            ),
            or: GitHub.Failure.refusal
        )
    }
}

extension GitHubContracts8.Agents.Repos.Pulls.AgentMerge.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "agents/repos"
        \.owner
        \.repo
        "pulls"
        \.pullNumber
        "agent-merge"
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, GitHubContracts8.Agents.Repos.Pulls.AgentMerge.Reply.DeleteHeaders>, HTTP.Reply.Nothing>, GitHub.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(GitHubContracts8.Agents.Repos.Pulls.AgentMerge.Reply.DeleteHeaders.self), HTTP.Reply.Nothing()), or: GitHub.Failure.refusal)
    }
}

extension GitHubContracts8.Agents.Repos.Pulls.AgentMerge {
    public enum Request {}
}

extension GitHubContracts8.Agents.Repos.Pulls.AgentMerge.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var allowedActions: [GitHubContracts8.Agents.Repos.Pulls.AgentMerge.Request.Replace.AllowedActions]

        public init(allowedActions: [GitHubContracts8.Agents.Repos.Pulls.AgentMerge.Request.Replace.AllowedActions]) {
            self.allowedActions = allowedActions
        }
    }
}

extension GitHubContracts8.Agents.Repos.Pulls.AgentMerge {
    public enum Reply {}
}

extension GitHubContracts8.Agents.Repos.Pulls.AgentMerge.Reply {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var cacheControl: Swift.String?

        public init(cacheControl: Swift.String? = nil) {
            self.cacheControl = cacheControl
        }
    }
}

extension GitHubContracts8.Agents.Repos.Pulls.AgentMerge.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var allowedActions: [GitHubContracts8.Agents.Repos.Pulls.AgentMerge.Reply.Get.AllowedActions]
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var user: GitHubContracts8.Agents.Repos.Pulls.AgentMerge.Reply.Get.User

        public init(
            allowedActions: [GitHubContracts8.Agents.Repos.Pulls.AgentMerge.Reply.Get.AllowedActions],
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            user: GitHubContracts8.Agents.Repos.Pulls.AgentMerge.Reply.Get.User
        ) {
            self.allowedActions = allowedActions
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.user = user
        }
    }
}

extension GitHubContracts8.Agents.Repos.Pulls.AgentMerge.Reply {
    public struct ReplaceHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var cacheControl: Swift.String?

        public init(cacheControl: Swift.String? = nil) {
            self.cacheControl = cacheControl
        }
    }
}

extension GitHubContracts8.Agents.Repos.Pulls.AgentMerge.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var allowedActions: [GitHubContracts8.Agents.Repos.Pulls.AgentMerge.Reply.Replace.AllowedActions]
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var user: GitHubContracts8.Agents.Repos.Pulls.AgentMerge.Reply.Replace.User

        public init(
            allowedActions: [GitHubContracts8.Agents.Repos.Pulls.AgentMerge.Reply.Replace.AllowedActions],
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            user: GitHubContracts8.Agents.Repos.Pulls.AgentMerge.Reply.Replace.User
        ) {
            self.allowedActions = allowedActions
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.user = user
        }
    }
}

extension GitHubContracts8.Agents.Repos.Pulls.AgentMerge.Reply {
    public struct DeleteHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var cacheControl: Swift.String?

        public init(cacheControl: Swift.String? = nil) {
            self.cacheControl = cacheControl
        }
    }
}

extension GitHubContracts8.Agents.Repos.Pulls.AgentMerge.Reply.GetHeaders {
    public static var names: [Swift.String] { ["Cache-Control"] }
    public static var lists: [Swift.String] { [] }
    public static var prefixes: [Swift.String] { [] }

    public init(values: Values, prefixed: [Swift.String: [Swift.String: Swift.String]]) {
        self.init(cacheControl: values.cacheControl)
    }

    public var values: Values { .init(cacheControl: cacheControl) }

    public var prefixed: [Swift.String: [Swift.String: Swift.String]] { [:] }
}

extension GitHubContracts8.Agents.Repos.Pulls.AgentMerge.Reply.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Cache-Control")
        public var cacheControl: Swift.String?

        public init(cacheControl: Swift.String? = nil) {
            self.cacheControl = cacheControl
        }
    }
}

extension GitHubContracts8.Agents.Repos.Pulls.AgentMerge.Reply.Get.AllowedActions {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "fix_ci": .fixCi
            case "resolve_merge_conflicts": .resolveMergeConflicts
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .fixCi: "fix_ci"
        case .resolveMergeConflicts: "resolve_merge_conflicts"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Pulls.AgentMerge.Reply.Get {
    public enum AllowedActions: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fixCi
        case resolveMergeConflicts
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Pulls.AgentMerge.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct User: Hashable, Sendable, JSON.Coded {
        public var id: Int64

        public init(id: Int64) {
            self.id = id
        }
    }
}

extension GitHubContracts8.Agents.Repos.Pulls.AgentMerge.Request.Replace.AllowedActions {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "fix_ci": .fixCi
            case "resolve_merge_conflicts": .resolveMergeConflicts
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .fixCi: "fix_ci"
        case .resolveMergeConflicts: "resolve_merge_conflicts"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Pulls.AgentMerge.Request.Replace {
    public enum AllowedActions: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fixCi
        case resolveMergeConflicts
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Pulls.AgentMerge.Reply.ReplaceHeaders {
    public static var names: [Swift.String] { ["Cache-Control"] }
    public static var lists: [Swift.String] { [] }
    public static var prefixes: [Swift.String] { [] }

    public init(values: Values, prefixed: [Swift.String: [Swift.String: Swift.String]]) {
        self.init(cacheControl: values.cacheControl)
    }

    public var values: Values { .init(cacheControl: cacheControl) }

    public var prefixed: [Swift.String: [Swift.String: Swift.String]] { [:] }
}

extension GitHubContracts8.Agents.Repos.Pulls.AgentMerge.Reply.ReplaceHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Cache-Control")
        public var cacheControl: Swift.String?

        public init(cacheControl: Swift.String? = nil) {
            self.cacheControl = cacheControl
        }
    }
}

extension GitHubContracts8.Agents.Repos.Pulls.AgentMerge.Reply.Replace.AllowedActions {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "fix_ci": .fixCi
            case "resolve_merge_conflicts": .resolveMergeConflicts
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .fixCi: "fix_ci"
        case .resolveMergeConflicts: "resolve_merge_conflicts"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Pulls.AgentMerge.Reply.Replace {
    public enum AllowedActions: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fixCi
        case resolveMergeConflicts
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Pulls.AgentMerge.Reply.Replace {
    @Coded(keys: .snake, nulls: .omitted)
    public struct User: Hashable, Sendable, JSON.Coded {
        public var id: Int64

        public init(id: Int64) {
            self.id = id
        }
    }
}

extension GitHubContracts8.Agents.Repos.Pulls.AgentMerge.Reply.DeleteHeaders {
    public static var names: [Swift.String] { ["Cache-Control"] }
    public static var lists: [Swift.String] { [] }
    public static var prefixes: [Swift.String] { [] }

    public init(values: Values, prefixed: [Swift.String: [Swift.String: Swift.String]]) {
        self.init(cacheControl: values.cacheControl)
    }

    public var values: Values { .init(cacheControl: cacheControl) }

    public var prefixed: [Swift.String: [Swift.String: Swift.String]] { [:] }
}

extension GitHubContracts8.Agents.Repos.Pulls.AgentMerge.Reply.DeleteHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Cache-Control")
        public var cacheControl: Swift.String?

        public init(cacheControl: Swift.String? = nil) {
            self.cacheControl = cacheControl
        }
    }
}
