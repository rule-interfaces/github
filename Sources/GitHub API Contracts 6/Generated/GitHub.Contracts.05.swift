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
    public struct Refs: Refs.Interface, Sendable {
        public protocol Interface {
            func create(
                owner: Swift.String,
                repo: Swift.String,
                _ request: GitHubContracts6.Repos.Git.Refs.Request.Create
            ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts6.Repos.Git.Refs.Reply.CreateHeaders, GitHub.GitRef>
            func update(owner: Swift.String, repo: Swift.String, ref: Swift.String, _ request: GitHubContracts6.Repos.Git.Refs.Request.Update) async throws(GitHub.Failure) -> GitHub.GitRef
            func delete(owner: Swift.String, repo: Swift.String, ref: Swift.String) async throws(GitHub.Failure)
        }
    }
}

extension GitHubContracts6.Repos.Git.Refs: HTTP.Interface {}

extension GitHubContracts6.Repos.Git.Refs.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "repos"
        \.owner
        \.repo
        "git/refs"
        HTTP.Body.json(GitHubContracts6.Repos.Git.Refs.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, GitHubContracts6.Repos.Git.Refs.Reply.CreateHeaders>, HTTP.Reply.JSON<GitHub.GitRef.Codec>>, GitHub.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(GitHubContracts6.Repos.Git.Refs.Reply.CreateHeaders.self), HTTP.Reply.JSON(GitHub.GitRef.coder)), or: GitHub.Failure.refusal)
    }
}

extension GitHubContracts6.Repos.Git.Refs.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "repos"
        \.owner
        \.repo
        "git/refs"
        HTTP.Segments.Reserved<Swift.String>()
        HTTP.Body.json(GitHubContracts6.Repos.Git.Refs.Request.Update.self)
    }
}

extension GitHubContracts6.Repos.Git.Refs.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "repos"
        \.owner
        \.repo
        "git/refs"
        HTTP.Segments.Reserved<Swift.String>()
    }
}

extension GitHubContracts6.Repos.Git.Refs {
    public enum Request {}
}

extension GitHubContracts6.Repos.Git.Refs.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var ref: Swift.String
        public var sha: Swift.String

        public init(ref: Swift.String, sha: Swift.String) {
            self.ref = ref
            self.sha = sha
        }
    }
}

extension GitHubContracts6.Repos.Git.Refs.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var sha: Swift.String
        public var force: Bool?

        public init(sha: Swift.String, force: Bool? = nil) {
            self.sha = sha
            self.force = force
        }
    }
}

extension GitHubContracts6.Repos.Git.Refs {
    public enum Reply {}
}

extension GitHubContracts6.Repos.Git.Refs.Reply {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var location: Swift.String?

        public init(location: Swift.String? = nil) {
            self.location = location
        }
    }
}

extension GitHubContracts6.Repos.Git.Refs.Reply.CreateHeaders {
    public static var names: [Swift.String] { ["Location"] }
    public static var lists: [Swift.String] { [] }
    public static var prefixes: [Swift.String] { [] }

    public init(values: Values, prefixed: [Swift.String: [Swift.String: Swift.String]]) {
        self.init(location: values.location)
    }

    public var values: Values { .init(location: location) }

    public var prefixed: [Swift.String: [Swift.String: Swift.String]] { [:] }
}

extension GitHubContracts6.Repos.Git.Refs.Reply.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Location")
        public var location: Swift.String?

        public init(location: Swift.String? = nil) {
            self.location = location
        }
    }
}
