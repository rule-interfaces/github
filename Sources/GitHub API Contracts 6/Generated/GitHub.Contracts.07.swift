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

extension GitHubContracts6.Repos.Git {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Trees: Trees.Interface, Sendable {
        public protocol Interface {
            func create(
                owner: Swift.String,
                repo: Swift.String,
                _ request: GitHubContracts6.Repos.Git.Trees.Request.Create
            ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts6.Repos.Git.Trees.Reply.CreateHeaders, GitHub.GitTree>
            func get(owner: Swift.String, repo: Swift.String, treeSha: Swift.String, _ query: GitHubContracts6.Repos.Git.Trees.Request.GetQuery) async throws(GitHub.Failure) -> GitHub.GitTree
        }
    }
}

extension GitHubContracts6.Repos.Git.Trees: HTTP.Interface {}

extension GitHubContracts6.Repos.Git.Trees.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "repos"
        \.owner
        \.repo
        "git/trees"
        HTTP.Body.json(GitHubContracts6.Repos.Git.Trees.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, GitHubContracts6.Repos.Git.Trees.Reply.CreateHeaders>, HTTP.Reply.JSON<GitHub.GitTree.Codec>>, GitHub.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(GitHubContracts6.Repos.Git.Trees.Reply.CreateHeaders.self), HTTP.Reply.JSON(GitHub.GitTree.coder)), or: GitHub.Failure.refusal)
    }
}

extension GitHubContracts6.Repos.Git.Trees.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "repos"
        \.owner
        \.repo
        "git/trees"
        HTTP.Segments.Reserved<Swift.String>()
        HTTP.Query.form(GitHubContracts6.Repos.Git.Trees.Request.GetQuery.self)
    }
}

extension GitHubContracts6.Repos.Git.Trees {
    public enum Request {}
}

extension GitHubContracts6.Repos.Git.Trees.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var tree: [GitHubContracts6.Repos.Git.Trees.Request.Create.Tree]
        public var baseTree: Swift.String?

        public init(tree: [GitHubContracts6.Repos.Git.Trees.Request.Create.Tree], baseTree: Swift.String? = nil) {
            self.tree = tree
            self.baseTree = baseTree
        }
    }
}

extension GitHubContracts6.Repos.Git.Trees.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var recursive: Swift.String?

        public init(recursive: Swift.String? = nil) {
            self.recursive = recursive
        }
    }
}

extension GitHubContracts6.Repos.Git.Trees {
    public enum Reply {}
}

extension GitHubContracts6.Repos.Git.Trees.Reply {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var location: Swift.String?

        public init(location: Swift.String? = nil) {
            self.location = location
        }
    }
}

extension GitHubContracts6.Repos.Git.Trees.Request.Create.Tree.Mode {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "100644": ._100644
            case "100755": ._100755
            case "040000": ._040000
            case "160000": ._160000
            case "120000": ._120000
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case ._100644: "100644"
        case ._100755: "100755"
        case ._040000: "040000"
        case ._160000: "160000"
        case ._120000: "120000"
        case .other(let value): value
        }
    }
}

extension GitHubContracts6.Repos.Git.Trees.Request.Create.Tree.TypeValue {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "blob": .blob
            case "tree": .tree
            case "commit": .commit
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .blob: "blob"
        case .tree: "tree"
        case .commit: "commit"
        case .other(let value): value
        }
    }
}

extension GitHubContracts6.Repos.Git.Trees.Request.Create.Tree {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case _100644
        case _100755
        case _040000
        case _160000
        case _120000
        case other(Swift.String)
    }
}

extension GitHubContracts6.Repos.Git.Trees.Request.Create.Tree {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case blob
        case tree
        case commit
        case other(Swift.String)
    }
}

extension GitHubContracts6.Repos.Git.Trees.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Tree: Hashable, Sendable, JSON.Coded {
        public var path: Swift.String?
        public var mode: GitHubContracts6.Repos.Git.Trees.Request.Create.Tree.Mode?
        public var type: GitHubContracts6.Repos.Git.Trees.Request.Create.Tree.TypeValue?
        public var sha: Swift.String?
        public var content: Swift.String?

        public init(
            path: Swift.String? = nil,
            mode: GitHubContracts6.Repos.Git.Trees.Request.Create.Tree.Mode? = nil,
            type: GitHubContracts6.Repos.Git.Trees.Request.Create.Tree.TypeValue? = nil,
            sha: Swift.String? = nil,
            content: Swift.String? = nil
        ) {
            self.path = path
            self.mode = mode
            self.type = type
            self.sha = sha
            self.content = content
        }
    }
}

extension GitHubContracts6.Repos.Git.Trees.Reply.CreateHeaders {
    public static var names: [Swift.String] { ["Location"] }
    public static var lists: [Swift.String] { [] }
    public static var prefixes: [Swift.String] { [] }

    public init(values: Values, prefixed: [Swift.String: [Swift.String: Swift.String]]) {
        self.init(location: values.location)
    }

    public var values: Values { .init(location: location) }

    public var prefixed: [Swift.String: [Swift.String: Swift.String]] { [:] }
}

extension GitHubContracts6.Repos.Git.Trees.Reply.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Location")
        public var location: Swift.String?

        public init(location: Swift.String? = nil) {
            self.location = location
        }
    }
}
