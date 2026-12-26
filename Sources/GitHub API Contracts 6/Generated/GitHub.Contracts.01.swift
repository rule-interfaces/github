import Coder_Macros
public import Form
public import Form_Macros
public import GitHub
public import GitHub_Types
public import GitHub_Types_1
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

extension GitHubContracts6.Repos.Git {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Blobs: Blobs.Interface, Sendable {
        public protocol Interface {
            func create(
                owner: Swift.String,
                repo: Swift.String,
                _ request: GitHubContracts6.Repos.Git.Blobs.Request.Create
            ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts6.Repos.Git.Blobs.Reply.CreateHeaders, GitHub.ShortBlob>
            func get(owner: Swift.String, repo: Swift.String, fileSha: Swift.String) async throws(GitHub.Failure) -> GitHub.Blob
        }
    }
}

extension GitHubContracts6.Repos.Git.Blobs: HTTP.Interface {}

extension GitHubContracts6.Repos.Git.Blobs.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "repos"
        \.owner
        \.repo
        "git/blobs"
        HTTP.Body.json(GitHubContracts6.Repos.Git.Blobs.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, GitHubContracts6.Repos.Git.Blobs.Reply.CreateHeaders>, HTTP.Reply.JSON<GitHub.ShortBlob.Codec>>,
            GitHub.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(GitHubContracts6.Repos.Git.Blobs.Reply.CreateHeaders.self), HTTP.Reply.JSON(GitHub.ShortBlob.coder)), or: GitHub.Failure.refusal)
    }
}

extension GitHubContracts6.Repos.Git.Blobs.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "repos"
        \.owner
        \.repo
        "git/blobs"
        \.fileSha
    }
}

extension GitHubContracts6.Repos.Git.Blobs {
    public enum Request {}
}

extension GitHubContracts6.Repos.Git.Blobs.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var content: Swift.String
        public var encoding: Swift.String?

        public init(content: Swift.String, encoding: Swift.String? = nil) {
            self.content = content
            self.encoding = encoding
        }
    }
}

extension GitHubContracts6.Repos.Git.Blobs {
    public enum Reply {}
}

extension GitHubContracts6.Repos.Git.Blobs.Reply {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var location: Swift.String?

        public init(location: Swift.String? = nil) {
            self.location = location
        }
    }
}

extension GitHubContracts6.Repos.Git.Blobs.Reply.CreateHeaders {
    public static var names: [Swift.String] { ["Location"] }
    public static var lists: [Swift.String] { [] }
    public static var prefixes: [Swift.String] { [] }

    public init(values: Values, prefixed: [Swift.String: [Swift.String: Swift.String]]) {
        self.init(location: values.location)
    }

    public var values: Values { .init(location: location) }

    public var prefixed: [Swift.String: [Swift.String: Swift.String]] { [:] }
}

extension GitHubContracts6.Repos.Git.Blobs.Reply.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Location")
        public var location: Swift.String?

        public init(location: Swift.String? = nil) {
            self.location = location
        }
    }
}
