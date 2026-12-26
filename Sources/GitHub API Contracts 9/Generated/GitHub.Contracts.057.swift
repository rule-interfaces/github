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

extension GitHubContracts9 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Gists: Gists.Interface, Sendable {
        public protocol Interface {
            var `public`: GitHubContracts9.Gists.Public { get }
            var starred: GitHubContracts9.Gists.Starred { get }
            var comments: GitHubContracts9.Gists.Comments { get }
            var commits: GitHubContracts9.Gists.Commits { get }
            var forks: GitHubContracts9.Gists.Forks { get }
            var star: GitHubContracts9.Gists.Star { get }
            func list(_ query: GitHubContracts9.Gists.Request.ListQuery) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts9.Gists.Reply.ListHeaders, [GitHub.BaseGist]>
            func create(_ request: GitHubContracts9.Gists.Request.Create) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts9.Gists.Reply.CreateHeaders, GitHub.GistSimple>
            func get(gistId: Swift.String) async throws(GitHub.Failure) -> GitHub.GistSimple
            func update(gistId: Swift.String, _ request: GitHubContracts9.Gists.Request.Update) async throws(GitHub.Failure) -> GitHub.GistSimple
            func delete(gistId: Swift.String) async throws(GitHub.Failure)
            func get(gistId: Swift.String, sha: Swift.String) async throws(GitHub.Failure) -> GitHub.GistSimple
        }
    }
}

extension GitHubContracts9.Gists: HTTP.Interface {}

extension GitHubContracts9.Gists.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "gists"
        HTTP.Query.form(GitHubContracts9.Gists.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, GitHubContracts9.Gists.Reply.ListHeaders>, HTTP.Reply.JSON<[GitHub.BaseGist].Codec>>, GitHub.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(GitHubContracts9.Gists.Reply.ListHeaders.self), HTTP.Reply.JSON([GitHub.BaseGist].coder)), or: GitHub.Failure.refusal)
    }
}

extension GitHubContracts9.Gists.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "gists"
        HTTP.Body.json(GitHubContracts9.Gists.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, GitHubContracts9.Gists.Reply.CreateHeaders>, HTTP.Reply.JSON<GitHub.GistSimple.Codec>>, GitHub.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(GitHubContracts9.Gists.Reply.CreateHeaders.self), HTTP.Reply.JSON(GitHub.GistSimple.coder)), or: GitHub.Failure.refusal)
    }
}

extension GitHubContracts9.Gists.GetGistId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("gists/public", "gists/starred")
        "gists"
        \.gistId
    }
}

extension GitHubContracts9.Gists.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "gists"
        \.gistId
        HTTP.Body.json(GitHubContracts9.Gists.Request.Update.self)
    }
}

extension GitHubContracts9.Gists.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "gists"
        \.gistId
    }
}

extension GitHubContracts9.Gists.GetGistIdSha: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("gists/{}/comments", "gists/{}/commits", "gists/{}/forks", "gists/{}/star")
        "gists"
        \.gistId
        \.sha
    }
}

extension GitHubContracts9.Gists {
    public enum Request {}
}

extension GitHubContracts9.Gists.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var perPage: Int64?
        public var page: Int64?

        public init(since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, perPage: Int64? = nil, page: Int64? = nil) {
            self.since = since
            self.perPage = perPage
            self.page = page
        }
    }
}

extension GitHubContracts9.Gists.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var files: [Swift.String: GitHubContracts9.Gists.Request.Create.Files]
        public var description: Swift.String?
        public var `public`: GitHubContracts9.Gists.Request.Create.Public?

        public init(files: [Swift.String: GitHubContracts9.Gists.Request.Create.Files], description: Swift.String? = nil, public: GitHubContracts9.Gists.Request.Create.Public? = nil) {
            self.files = files
            self.description = description
            self.`public` = `public`
        }
    }
}

extension GitHubContracts9.Gists.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var description: Swift.String?
        public var files: [Swift.String: GitHubContracts9.Gists.Request.Update.Files]?

        public init(description: Swift.String? = nil, files: [Swift.String: GitHubContracts9.Gists.Request.Update.Files]? = nil) {
            self.description = description
            self.files = files
        }
    }
}

extension GitHubContracts9.Gists {
    public enum Reply {}
}

extension GitHubContracts9.Gists.Reply {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}

extension GitHubContracts9.Gists.Reply {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var location: Swift.String?

        public init(location: Swift.String? = nil) {
            self.location = location
        }
    }
}

extension GitHubContracts9.Gists.Reply.ListHeaders {
    public static var names: [Swift.String] { ["Link"] }
    public static var lists: [Swift.String] { [] }
    public static var prefixes: [Swift.String] { [] }

    public init(values: Values, prefixed: [Swift.String: [Swift.String: Swift.String]]) {
        self.init(link: values.link)
    }

    public var values: Values { .init(link: link) }

    public var prefixed: [Swift.String: [Swift.String: Swift.String]] { [:] }
}

extension GitHubContracts9.Gists.Reply.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Link")
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}

extension GitHubContracts9.Gists.Request.Create.Public.Choice {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "true": .`true`
            case "false": .`false`
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .`true`: "true"
        case .`false`: "false"
        case .other(let value): value
        }
    }
}

extension GitHubContracts9.Gists.Request.Create.Public {
    public static var coder: GitHub.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("true"), .string("false")].contains(json) { return .choice(try GitHubContracts9.Gists.Request.Create.Public.Choice.coder.parse(json: json)) }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .flag(let value): try Bool.coder.json(value)
                case .choice(let value): try GitHubContracts9.Gists.Request.Create.Public.Choice.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension GitHubContracts9.Gists.Request.Create.Public {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `true`
        case `false`
        case other(Swift.String)
    }
}

extension GitHubContracts9.Gists.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Files: Hashable, Sendable, JSON.Coded {
        public var content: Swift.String

        public init(content: Swift.String) {
            self.content = content
        }
    }
}

extension GitHubContracts9.Gists.Request.Create {
    public enum Public: Hashable, Sendable, JSON.Coded {
        indirect case flag(Bool)
        indirect case choice(GitHubContracts9.Gists.Request.Create.Public.Choice)
        case other(JSON)
    }
}

extension GitHubContracts9.Gists.Reply.CreateHeaders {
    public static var names: [Swift.String] { ["Location"] }
    public static var lists: [Swift.String] { [] }
    public static var prefixes: [Swift.String] { [] }

    public init(values: Values, prefixed: [Swift.String: [Swift.String: Swift.String]]) {
        self.init(location: values.location)
    }

    public var values: Values { .init(location: location) }

    public var prefixed: [Swift.String: [Swift.String: Swift.String]] { [:] }
}

extension GitHubContracts9.Gists.Reply.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Location")
        public var location: Swift.String?

        public init(location: Swift.String? = nil) {
            self.location = location
        }
    }
}

extension GitHubContracts9.Gists.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Files: Hashable, Sendable, JSON.Coded {
        public var content: Swift.String?
        public var filename: Swift.String?

        public init(content: Swift.String? = nil, filename: Swift.String? = nil) {
            self.content = content
            self.filename = filename
        }
    }
}
