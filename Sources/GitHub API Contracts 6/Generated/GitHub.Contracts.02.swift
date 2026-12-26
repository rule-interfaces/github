public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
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
public import IETF_RFC_3339
public import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension GitHubContracts6.Repos.Git {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Commits: Commits.Interface, Sendable {
        public protocol Interface {
            func create(
                owner: Swift.String,
                repo: Swift.String,
                _ request: GitHubContracts6.Repos.Git.Commits.Request.Create
            ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts6.Repos.Git.Commits.Reply.CreateHeaders, GitHub.GitCommit>
            func get(owner: Swift.String, repo: Swift.String, commitSha: Swift.String) async throws(GitHub.Failure) -> GitHub.GitCommit
        }
    }
}

extension GitHubContracts6.Repos.Git.Commits: HTTP.Interface {}

extension GitHubContracts6.Repos.Git.Commits.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "repos"
        \.owner
        \.repo
        "git/commits"
        HTTP.Body.json(GitHubContracts6.Repos.Git.Commits.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, GitHubContracts6.Repos.Git.Commits.Reply.CreateHeaders>, HTTP.Reply.JSON<GitHub.GitCommit.Codec>>,
            GitHub.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(GitHubContracts6.Repos.Git.Commits.Reply.CreateHeaders.self), HTTP.Reply.JSON(GitHub.GitCommit.coder)), or: GitHub.Failure.refusal)
    }
}

extension GitHubContracts6.Repos.Git.Commits.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "repos"
        \.owner
        \.repo
        "git/commits"
        HTTP.Segments.Reserved<Swift.String>()
    }
}

extension GitHubContracts6.Repos.Git.Commits {
    public enum Request {}
}

extension GitHubContracts6.Repos.Git.Commits.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var message: Swift.String
        public var tree: Swift.String
        public var parents: [Swift.String]?
        public var author: GitHubContracts6.Repos.Git.Commits.Request.Create.Author?
        public var committer: GitHubContracts6.Repos.Git.Commits.Request.Create.Committer?
        public var signature: Swift.String?

        public init(
            message: Swift.String,
            tree: Swift.String,
            parents: [Swift.String]? = nil,
            author: GitHubContracts6.Repos.Git.Commits.Request.Create.Author? = nil,
            committer: GitHubContracts6.Repos.Git.Commits.Request.Create.Committer? = nil,
            signature: Swift.String? = nil
        ) {
            self.message = message
            self.tree = tree
            self.parents = parents
            self.author = author
            self.committer = committer
            self.signature = signature
        }
    }
}

extension GitHubContracts6.Repos.Git.Commits {
    public enum Reply {}
}

extension GitHubContracts6.Repos.Git.Commits.Reply {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var location: Swift.String?

        public init(location: Swift.String? = nil) {
            self.location = location
        }
    }
}

extension GitHubContracts6.Repos.Git.Commits.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Author: Hashable, Sendable, JSON.Coded {
        public var name: Swift.String
        public var email: Swift.String
        public var date: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(name: Swift.String, email: Swift.String, date: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.name = name
            self.email = email
            self.date = date
        }
    }
}

extension GitHubContracts6.Repos.Git.Commits.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Committer: Hashable, Sendable, JSON.Coded {
        public var name: Swift.String?
        public var email: Swift.String?
        public var date: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(name: Swift.String? = nil, email: Swift.String? = nil, date: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.name = name
            self.email = email
            self.date = date
        }
    }
}

extension GitHubContracts6.Repos.Git.Commits.Reply.CreateHeaders {
    public static var names: [Swift.String] { ["Location"] }
    public static var lists: [Swift.String] { [] }
    public static var prefixes: [Swift.String] { [] }

    public init(values: Values, prefixed: [Swift.String: [Swift.String: Swift.String]]) {
        self.init(location: values.location)
    }

    public var values: Values { .init(location: location) }

    public var prefixed: [Swift.String: [Swift.String: Swift.String]] { [:] }
}

extension GitHubContracts6.Repos.Git.Commits.Reply.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Location")
        public var location: Swift.String?

        public init(location: Swift.String? = nil) {
            self.location = location
        }
    }
}
