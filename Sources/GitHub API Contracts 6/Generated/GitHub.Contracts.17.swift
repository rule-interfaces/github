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

extension GitHubContracts6.Repos {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Import: Import.Interface, Sendable {
        public protocol Interface {
            var authors: GitHubContracts6.Repos.Import.Authors { get }
            var largeFiles: GitHubContracts6.Repos.Import.LargeFiles { get }
            var lfs: GitHubContracts6.Repos.Import.Lfs { get }
            func get(owner: Swift.String, repo: Swift.String) async throws(GitHub.Failure) -> GitHub.Import
            func replace(
                owner: Swift.String,
                repo: Swift.String,
                _ request: GitHubContracts6.Repos.Import.Request.Replace
            ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts6.Repos.Import.Reply.ReplaceHeaders, GitHub.Import>
            func update(owner: Swift.String, repo: Swift.String, _ request: GitHubContracts6.Repos.Import.Request.Update) async throws(GitHub.Failure) -> GitHub.Import
            func delete(owner: Swift.String, repo: Swift.String) async throws(GitHub.Failure)
        }
    }
}

extension GitHubContracts6.Repos.Import: HTTP.Interface {}

extension GitHubContracts6.Repos.Import.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "repos"
        \.owner
        \.repo
        "import"
    }
}

extension GitHubContracts6.Repos.Import.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "repos"
        \.owner
        \.repo
        "import"
        HTTP.Body.json(GitHubContracts6.Repos.Import.Request.Replace.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, GitHubContracts6.Repos.Import.Reply.ReplaceHeaders>, HTTP.Reply.JSON<GitHub.Import.Codec>>, GitHub.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(GitHubContracts6.Repos.Import.Reply.ReplaceHeaders.self), HTTP.Reply.JSON(GitHub.Import.coder)), or: GitHub.Failure.refusal)
    }
}

extension GitHubContracts6.Repos.Import.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "repos"
        \.owner
        \.repo
        "import"
        HTTP.Body.json(GitHubContracts6.Repos.Import.Request.Update.self)
    }
}

extension GitHubContracts6.Repos.Import.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "repos"
        \.owner
        \.repo
        "import"
    }
}

extension GitHubContracts6.Repos.Import {
    public enum Request {}
}

extension GitHubContracts6.Repos.Import.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var vcsUrl: Swift.String
        public var vcs: GitHubContracts6.Repos.Import.Request.Replace.Vcs?
        public var vcsUsername: Swift.String?
        public var vcsPassword: Swift.String?
        public var tfvcProject: Swift.String?

        public init(
            vcsUrl: Swift.String,
            vcs: GitHubContracts6.Repos.Import.Request.Replace.Vcs? = nil,
            vcsUsername: Swift.String? = nil,
            vcsPassword: Swift.String? = nil,
            tfvcProject: Swift.String? = nil
        ) {
            self.vcsUrl = vcsUrl
            self.vcs = vcs
            self.vcsUsername = vcsUsername
            self.vcsPassword = vcsPassword
            self.tfvcProject = tfvcProject
        }
    }
}

extension GitHubContracts6.Repos.Import.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var vcsUsername: Swift.String?
        public var vcsPassword: Swift.String?
        public var vcs: GitHubContracts6.Repos.Import.Request.Update.Vcs?
        public var tfvcProject: Swift.String?

        public init(vcsUsername: Swift.String? = nil, vcsPassword: Swift.String? = nil, vcs: GitHubContracts6.Repos.Import.Request.Update.Vcs? = nil, tfvcProject: Swift.String? = nil) {
            self.vcsUsername = vcsUsername
            self.vcsPassword = vcsPassword
            self.vcs = vcs
            self.tfvcProject = tfvcProject
        }
    }
}

extension GitHubContracts6.Repos.Import {
    public enum Reply {}
}

extension GitHubContracts6.Repos.Import.Reply {
    public struct ReplaceHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var location: Swift.String?

        public init(location: Swift.String? = nil) {
            self.location = location
        }
    }
}

extension GitHubContracts6.Repos.Import.Request.Replace.Vcs {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "subversion": .subversion
            case "git": .git
            case "mercurial": .mercurial
            case "tfvc": .tfvc
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .subversion: "subversion"
        case .git: "git"
        case .mercurial: "mercurial"
        case .tfvc: "tfvc"
        case .other(let value): value
        }
    }
}

extension GitHubContracts6.Repos.Import.Request.Replace {
    public enum Vcs: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case subversion
        case git
        case mercurial
        case tfvc
        case other(Swift.String)
    }
}

extension GitHubContracts6.Repos.Import.Reply.ReplaceHeaders {
    public static var names: [Swift.String] { ["Location"] }
    public static var lists: [Swift.String] { [] }
    public static var prefixes: [Swift.String] { [] }

    public init(values: Values, prefixed: [Swift.String: [Swift.String: Swift.String]]) {
        self.init(location: values.location)
    }

    public var values: Values { .init(location: location) }

    public var prefixed: [Swift.String: [Swift.String: Swift.String]] { [:] }
}

extension GitHubContracts6.Repos.Import.Reply.ReplaceHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Location")
        public var location: Swift.String?

        public init(location: Swift.String? = nil) {
            self.location = location
        }
    }
}

extension GitHubContracts6.Repos.Import.Request.Update.Vcs {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "subversion": .subversion
            case "tfvc": .tfvc
            case "git": .git
            case "mercurial": .mercurial
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .subversion: "subversion"
        case .tfvc: "tfvc"
        case .git: "git"
        case .mercurial: "mercurial"
        case .other(let value): value
        }
    }
}

extension GitHubContracts6.Repos.Import.Request.Update {
    public enum Vcs: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case subversion
        case tfvc
        case git
        case mercurial
        case other(Swift.String)
    }
}
