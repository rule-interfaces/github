public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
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
public import IETF_RFC_3339
public import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension GitHubContracts6.Repos.Git {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Tags: Tags.Interface, Sendable {
        public protocol Interface {
            func create(
                owner: Swift.String,
                repo: Swift.String,
                _ request: GitHubContracts6.Repos.Git.Tags.Request.Create
            ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts6.Repos.Git.Tags.Reply.CreateHeaders, GitHub.GitTag>
            func get(owner: Swift.String, repo: Swift.String, tagSha: Swift.String) async throws(GitHub.Failure) -> GitHub.GitTag
        }
    }
}

extension GitHubContracts6.Repos.Git.Tags: HTTP.Interface {}

extension GitHubContracts6.Repos.Git.Tags.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "repos"
        \.owner
        \.repo
        "git/tags"
        HTTP.Body.json(GitHubContracts6.Repos.Git.Tags.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, GitHubContracts6.Repos.Git.Tags.Reply.CreateHeaders>, HTTP.Reply.JSON<GitHub.GitTag.Codec>>, GitHub.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(GitHubContracts6.Repos.Git.Tags.Reply.CreateHeaders.self), HTTP.Reply.JSON(GitHub.GitTag.coder)), or: GitHub.Failure.refusal)
    }
}

extension GitHubContracts6.Repos.Git.Tags.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "repos"
        \.owner
        \.repo
        "git/tags"
        \.tagSha
    }
}

extension GitHubContracts6.Repos.Git.Tags {
    public enum Request {}
}

extension GitHubContracts6.Repos.Git.Tags.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var tag: Swift.String
        public var message: Swift.String
        public var object: Swift.String
        public var type: GitHubContracts6.Repos.Git.Tags.Request.Create.TypeValue
        public var tagger: GitHubContracts6.Repos.Git.Tags.Request.Create.Tagger?

        public init(
            tag: Swift.String,
            message: Swift.String,
            object: Swift.String,
            type: GitHubContracts6.Repos.Git.Tags.Request.Create.TypeValue,
            tagger: GitHubContracts6.Repos.Git.Tags.Request.Create.Tagger? = nil
        ) {
            self.tag = tag
            self.message = message
            self.object = object
            self.type = type
            self.tagger = tagger
        }
    }
}

extension GitHubContracts6.Repos.Git.Tags {
    public enum Reply {}
}

extension GitHubContracts6.Repos.Git.Tags.Reply {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var location: Swift.String?

        public init(location: Swift.String? = nil) {
            self.location = location
        }
    }
}

extension GitHubContracts6.Repos.Git.Tags.Request.Create.TypeValue {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "commit": .commit
            case "tree": .tree
            case "blob": .blob
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .commit: "commit"
        case .tree: "tree"
        case .blob: "blob"
        case .other(let value): value
        }
    }
}

extension GitHubContracts6.Repos.Git.Tags.Request.Create {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case commit
        case tree
        case blob
        case other(Swift.String)
    }
}

extension GitHubContracts6.Repos.Git.Tags.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Tagger: Hashable, Sendable, JSON.Coded {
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

extension GitHubContracts6.Repos.Git.Tags.Reply.CreateHeaders {
    public static var names: [Swift.String] { ["Location"] }
    public static var lists: [Swift.String] { [] }
    public static var prefixes: [Swift.String] { [] }

    public init(values: Values, prefixed: [Swift.String: [Swift.String: Swift.String]]) {
        self.init(location: values.location)
    }

    public var values: Values { .init(location: location) }

    public var prefixed: [Swift.String: [Swift.String: Swift.String]] { [:] }
}

extension GitHubContracts6.Repos.Git.Tags.Reply.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Location")
        public var location: Swift.String?

        public init(location: Swift.String? = nil) {
            self.location = location
        }
    }
}
