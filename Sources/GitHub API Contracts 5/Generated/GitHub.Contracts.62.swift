import Coder_Macros
public import Form
public import Form_Macros
public import GitHub
public import GitHub_Types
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

extension GitHubContracts5.Repos.DependencyGraph {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Compare: Compare.Interface, Sendable {
        public protocol Interface {
            func list(
                owner: Swift.String,
                repo: Swift.String,
                basehead: Swift.String,
                _ query: GitHubContracts5.Repos.DependencyGraph.Compare.Request.ListQuery
            ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts5.Repos.DependencyGraph.Compare.Reply.ListHeaders, [GitHubContracts5.Repos.DependencyGraph.Compare.Reply.List]>
        }
    }
}

extension GitHubContracts5.Repos.DependencyGraph.Compare: HTTP.Interface {}

extension GitHubContracts5.Repos.DependencyGraph.Compare.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "repos"
        \.owner
        \.repo
        "dependency-graph/compare"
        HTTP.Segments.Reserved<Swift.String>()
        HTTP.Query.form(GitHubContracts5.Repos.DependencyGraph.Compare.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, GitHubContracts5.Repos.DependencyGraph.Compare.Reply.ListHeaders>,
                HTTP.Reply.JSON<[GitHubContracts5.Repos.DependencyGraph.Compare.Reply.List].Codec>
            >,
            GitHub.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(GitHubContracts5.Repos.DependencyGraph.Compare.Reply.ListHeaders.self),
                HTTP.Reply.JSON([GitHubContracts5.Repos.DependencyGraph.Compare.Reply.List].coder)
            ),
            or: GitHub.Failure.refusal
        )
    }
}

extension GitHubContracts5.Repos.DependencyGraph.Compare {
    public enum Request {}
}

extension GitHubContracts5.Repos.DependencyGraph.Compare.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var name: Swift.String?

        public init(name: Swift.String? = nil) {
            self.name = name
        }
    }
}

extension GitHubContracts5.Repos.DependencyGraph.Compare {
    public enum Reply {}
}

extension GitHubContracts5.Repos.DependencyGraph.Compare.Reply {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}

extension GitHubContracts5.Repos.DependencyGraph.Compare.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var changeType: GitHubContracts5.Repos.DependencyGraph.Compare.Reply.List.ChangeType
        public var manifest: Swift.String
        public var ecosystem: Swift.String
        public var name: Swift.String
        public var version: Swift.String
        public var vulnerabilities: [GitHubContracts5.Repos.DependencyGraph.Compare.Reply.List.Vulnerabilities]
        public var scope: GitHubContracts5.Repos.DependencyGraph.Compare.Reply.List.Scope
        public var packageUrl: Swift.String?
        public var license: Swift.String?
        public var sourceRepositoryUrl: Swift.String?

        public init(
            changeType: GitHubContracts5.Repos.DependencyGraph.Compare.Reply.List.ChangeType,
            manifest: Swift.String,
            ecosystem: Swift.String,
            name: Swift.String,
            version: Swift.String,
            vulnerabilities: [GitHubContracts5.Repos.DependencyGraph.Compare.Reply.List.Vulnerabilities],
            scope: GitHubContracts5.Repos.DependencyGraph.Compare.Reply.List.Scope,
            packageUrl: Swift.String? = nil,
            license: Swift.String? = nil,
            sourceRepositoryUrl: Swift.String? = nil
        ) {
            self.changeType = changeType
            self.manifest = manifest
            self.ecosystem = ecosystem
            self.name = name
            self.version = version
            self.vulnerabilities = vulnerabilities
            self.scope = scope
            self.packageUrl = packageUrl
            self.license = license
            self.sourceRepositoryUrl = sourceRepositoryUrl
        }
    }
}

extension GitHubContracts5.Repos.DependencyGraph.Compare.Reply.ListHeaders {
    public static var names: [Swift.String] { ["Link"] }
    public static var lists: [Swift.String] { [] }
    public static var prefixes: [Swift.String] { [] }

    public init(values: Values, prefixed: [Swift.String: [Swift.String: Swift.String]]) {
        self.init(link: values.link)
    }

    public var values: Values { .init(link: link) }

    public var prefixed: [Swift.String: [Swift.String: Swift.String]] { [:] }
}

extension GitHubContracts5.Repos.DependencyGraph.Compare.Reply.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Link")
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}

extension GitHubContracts5.Repos.DependencyGraph.Compare.Reply.List.ChangeType {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "added": .added
            case "removed": .removed
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .added: "added"
        case .removed: "removed"
        case .other(let value): value
        }
    }
}

extension GitHubContracts5.Repos.DependencyGraph.Compare.Reply.List.Scope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "unknown": .unknown
            case "runtime": .runtime
            case "development": .development
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .unknown: "unknown"
        case .runtime: "runtime"
        case .development: "development"
        case .other(let value): value
        }
    }
}

extension GitHubContracts5.Repos.DependencyGraph.Compare.Reply.List {
    public enum ChangeType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case added
        case removed
        case other(Swift.String)
    }
}

extension GitHubContracts5.Repos.DependencyGraph.Compare.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Vulnerabilities: Hashable, Sendable, JSON.Coded {
        public var severity: Swift.String
        public var advisoryGhsaId: Swift.String
        public var advisorySummary: Swift.String
        public var advisoryUrl: Swift.String

        public init(severity: Swift.String, advisoryGhsaId: Swift.String, advisorySummary: Swift.String, advisoryUrl: Swift.String) {
            self.severity = severity
            self.advisoryGhsaId = advisoryGhsaId
            self.advisorySummary = advisorySummary
            self.advisoryUrl = advisoryUrl
        }
    }
}

extension GitHubContracts5.Repos.DependencyGraph.Compare.Reply.List {
    public enum Scope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case unknown
        case runtime
        case development
        case other(Swift.String)
    }
}
