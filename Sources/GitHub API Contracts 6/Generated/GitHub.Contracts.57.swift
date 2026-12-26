public import GitHub
public import GitHub_Types
public import GitHub_Types_2
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension GitHubContracts6.Repos {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Pages: Pages.Interface, Sendable {
        public protocol Interface {
            var builds: GitHubContracts6.Repos.Pages.Builds { get }
            var deployments: GitHubContracts6.Repos.Pages.Deployments { get }
            var health: GitHubContracts6.Repos.Pages.Health { get }
            func get(owner: Swift.String, repo: Swift.String) async throws(GitHub.Failure) -> GitHub.Page
            func create(owner: Swift.String, repo: Swift.String, _ request: GitHubContracts6.Repos.Pages.Request.Create) async throws(GitHub.Failure) -> GitHub.Page
            func replace(owner: Swift.String, repo: Swift.String, _ request: GitHubContracts6.Repos.Pages.Request.Replace) async throws(GitHub.Failure)
            func delete(owner: Swift.String, repo: Swift.String) async throws(GitHub.Failure)
        }
    }
}

extension GitHubContracts6.Repos.Pages: HTTP.Interface {}

extension GitHubContracts6.Repos.Pages.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "repos"
        \.owner
        \.repo
        "pages"
    }
}

extension GitHubContracts6.Repos.Pages.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "repos"
        \.owner
        \.repo
        "pages"
        HTTP.Body.json(GitHubContracts6.Repos.Pages.Request.Create.self)
    }
}

extension GitHubContracts6.Repos.Pages.Replace: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "repos"
        \.owner
        \.repo
        "pages"
        HTTP.Body.json(GitHubContracts6.Repos.Pages.Request.Replace.self)
    }
}

extension GitHubContracts6.Repos.Pages.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "repos"
        \.owner
        \.repo
        "pages"
    }
}

extension GitHubContracts6.Repos.Pages {
    public enum Request {}
}

extension GitHubContracts6.Repos.Pages.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var buildType: GitHubContracts6.Repos.Pages.Request.Create.BuildType?
        public var source: GitHubContracts6.Repos.Pages.Request.Create.Source?

        public init(buildType: GitHubContracts6.Repos.Pages.Request.Create.BuildType? = nil, source: GitHubContracts6.Repos.Pages.Request.Create.Source? = nil) {
            self.buildType = buildType
            self.source = source
        }
    }
}

extension GitHubContracts6.Repos.Pages.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var cname: Swift.String?
        public var httpsEnforced: Bool?
        public var buildType: GitHubContracts6.Repos.Pages.Request.Replace.BuildType?
        public var source: GitHubContracts6.Repos.Pages.Request.Replace.Source?

        public init(
            cname: Swift.String? = nil,
            httpsEnforced: Bool? = nil,
            buildType: GitHubContracts6.Repos.Pages.Request.Replace.BuildType? = nil,
            source: GitHubContracts6.Repos.Pages.Request.Replace.Source? = nil
        ) {
            self.cname = cname
            self.httpsEnforced = httpsEnforced
            self.buildType = buildType
            self.source = source
        }
    }
}

extension GitHubContracts6.Repos.Pages.Request.Create.BuildType {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "legacy": .legacy
            case "workflow": .workflow
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .legacy: "legacy"
        case .workflow: "workflow"
        case .other(let value): value
        }
    }
}

extension GitHubContracts6.Repos.Pages.Request.Create.Source.Path {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "/": .empty
            case "/docs": .docs
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .empty: "/"
        case .docs: "/docs"
        case .other(let value): value
        }
    }
}

extension GitHubContracts6.Repos.Pages.Request.Create.Source {
    public enum Path: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case empty
        case docs
        case other(Swift.String)
    }
}

extension GitHubContracts6.Repos.Pages.Request.Create {
    public enum BuildType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case legacy
        case workflow
        case other(Swift.String)
    }
}

extension GitHubContracts6.Repos.Pages.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Source: Hashable, Sendable, JSON.Coded {
        public var branch: Swift.String
        public var path: GitHubContracts6.Repos.Pages.Request.Create.Source.Path?

        public init(branch: Swift.String, path: GitHubContracts6.Repos.Pages.Request.Create.Source.Path? = nil) {
            self.branch = branch
            self.path = path
        }
    }
}

extension GitHubContracts6.Repos.Pages.Request.Replace.BuildType {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "legacy": .legacy
            case "workflow": .workflow
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .legacy: "legacy"
        case .workflow: "workflow"
        case .other(let value): value
        }
    }
}

extension GitHubContracts6.Repos.Pages.Request.Replace.Source.Choice {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "gh-pages": .ghPages
            case "master": .master
            case "master /docs": .masterDocs
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .ghPages: "gh-pages"
        case .master: "master"
        case .masterDocs: "master /docs"
        case .other(let value): value
        }
    }
}

extension GitHubContracts6.Repos.Pages.Request.Replace.Source.Object.Path {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "/": .empty
            case "/docs": .docs
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .empty: "/"
        case .docs: "/docs"
        case .other(let value): value
        }
    }
}

extension GitHubContracts6.Repos.Pages.Request.Replace.Source.Object {
    public enum Path: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case empty
        case docs
        case other(Swift.String)
    }
}

extension GitHubContracts6.Repos.Pages.Request.Replace.Source {
    public static var coder: GitHub.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && GitHub.has(json, ["branch", "path"]) { return .object(try GitHubContracts6.Repos.Pages.Request.Replace.Source.Object.coder.parse(json: json)) }
                if json.isString && [.string("gh-pages"), .string("master"), .string("master /docs")].contains(json) {
                    return .choice(try GitHubContracts6.Repos.Pages.Request.Replace.Source.Choice.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .choice(let value): try GitHubContracts6.Repos.Pages.Request.Replace.Source.Choice.coder.json(value)
                case .object(let value): try GitHubContracts6.Repos.Pages.Request.Replace.Source.Object.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension GitHubContracts6.Repos.Pages.Request.Replace.Source {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ghPages
        case master
        case masterDocs
        case other(Swift.String)
    }
}

extension GitHubContracts6.Repos.Pages.Request.Replace.Source {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var branch: Swift.String
        public var path: GitHubContracts6.Repos.Pages.Request.Replace.Source.Object.Path

        public init(branch: Swift.String, path: GitHubContracts6.Repos.Pages.Request.Replace.Source.Object.Path) {
            self.branch = branch
            self.path = path
        }
    }
}

extension GitHubContracts6.Repos.Pages.Request.Replace {
    public enum BuildType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case legacy
        case workflow
        case other(Swift.String)
    }
}

extension GitHubContracts6.Repos.Pages.Request.Replace {
    public enum Source: Hashable, Sendable, JSON.Coded {
        indirect case choice(GitHubContracts6.Repos.Pages.Request.Replace.Source.Choice)
        indirect case object(GitHubContracts6.Repos.Pages.Request.Replace.Source.Object)
        case other(JSON)
    }
}
