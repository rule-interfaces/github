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

extension GitHubContracts7.Repos {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Releases: Releases.Interface, Sendable {
        public protocol Interface {
            var assets: GitHubContracts7.Repos.Releases.Assets { get }
            var generateNotes: GitHubContracts7.Repos.Releases.GenerateNotes { get }
            var latest: GitHubContracts7.Repos.Releases.Latest { get }
            var tags: GitHubContracts7.Repos.Releases.Tags { get }
            var reactions: GitHubContracts7.Repos.Releases.Reactions { get }
            func list(
                owner: Swift.String,
                repo: Swift.String,
                _ query: GitHubContracts7.Repos.Releases.Request.ListQuery
            ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts7.Repos.Releases.Reply.ListHeaders, [GitHub.Release]>
            func create(
                owner: Swift.String,
                repo: Swift.String,
                _ request: GitHubContracts7.Repos.Releases.Request.Create
            ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts7.Repos.Releases.Reply.CreateHeaders, GitHub.Release>
            func get(owner: Swift.String, repo: Swift.String, releaseId: Int64) async throws(GitHub.Failure) -> GitHub.Release
            func update(owner: Swift.String, repo: Swift.String, releaseId: Int64, _ request: GitHubContracts7.Repos.Releases.Request.Update) async throws(GitHub.Failure) -> GitHub.Release
            func delete(owner: Swift.String, repo: Swift.String, releaseId: Int64) async throws(GitHub.Failure)
        }
    }
}

extension GitHubContracts7.Repos.Releases: HTTP.Interface {}

extension GitHubContracts7.Repos.Releases.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "repos"
        \.owner
        \.repo
        "releases"
        HTTP.Query.form(GitHubContracts7.Repos.Releases.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, GitHubContracts7.Repos.Releases.Reply.ListHeaders>, HTTP.Reply.JSON<[GitHub.Release].Codec>>, GitHub.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(GitHubContracts7.Repos.Releases.Reply.ListHeaders.self), HTTP.Reply.JSON([GitHub.Release].coder)), or: GitHub.Failure.refusal)
    }
}

extension GitHubContracts7.Repos.Releases.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "repos"
        \.owner
        \.repo
        "releases"
        HTTP.Body.json(GitHubContracts7.Repos.Releases.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, GitHubContracts7.Repos.Releases.Reply.CreateHeaders>, HTTP.Reply.JSON<GitHub.Release.Codec>>, GitHub.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(GitHubContracts7.Repos.Releases.Reply.CreateHeaders.self), HTTP.Reply.JSON(GitHub.Release.coder)), or: GitHub.Failure.refusal)
    }
}

extension GitHubContracts7.Repos.Releases.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("repos/{}/{}/releases/latest")
        "repos"
        \.owner
        \.repo
        "releases"
        \.releaseId
    }
}

extension GitHubContracts7.Repos.Releases.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "repos"
        \.owner
        \.repo
        "releases"
        \.releaseId
        HTTP.Body.json(GitHubContracts7.Repos.Releases.Request.Update.self)
    }
}

extension GitHubContracts7.Repos.Releases.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "repos"
        \.owner
        \.repo
        "releases"
        \.releaseId
    }
}

extension GitHubContracts7.Repos.Releases {
    public enum Request {}
}

extension GitHubContracts7.Repos.Releases.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var perPage: Int64?
        public var page: Int64?

        public init(perPage: Int64? = nil, page: Int64? = nil) {
            self.perPage = perPage
            self.page = page
        }
    }
}

extension GitHubContracts7.Repos.Releases.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var tagName: Swift.String
        public var targetCommitish: Swift.String?
        public var name: Swift.String?
        public var body: Swift.String?
        public var draft: Bool?
        public var prerelease: Bool?
        public var discussionCategoryName: Swift.String?
        public var generateReleaseNotes: Bool?
        public var makeLatest: GitHubContracts7.Repos.Releases.Request.Create.MakeLatest?

        public init(
            tagName: Swift.String,
            targetCommitish: Swift.String? = nil,
            name: Swift.String? = nil,
            body: Swift.String? = nil,
            draft: Bool? = nil,
            prerelease: Bool? = nil,
            discussionCategoryName: Swift.String? = nil,
            generateReleaseNotes: Bool? = nil,
            makeLatest: GitHubContracts7.Repos.Releases.Request.Create.MakeLatest? = nil
        ) {
            self.tagName = tagName
            self.targetCommitish = targetCommitish
            self.name = name
            self.body = body
            self.draft = draft
            self.prerelease = prerelease
            self.discussionCategoryName = discussionCategoryName
            self.generateReleaseNotes = generateReleaseNotes
            self.makeLatest = makeLatest
        }
    }
}

extension GitHubContracts7.Repos.Releases.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var tagName: Swift.String?
        public var targetCommitish: Swift.String?
        public var name: Swift.String?
        public var body: Swift.String?
        public var draft: Bool?
        public var prerelease: Bool?
        public var makeLatest: GitHubContracts7.Repos.Releases.Request.Update.MakeLatest?
        public var discussionCategoryName: Swift.String?

        public init(
            tagName: Swift.String? = nil,
            targetCommitish: Swift.String? = nil,
            name: Swift.String? = nil,
            body: Swift.String? = nil,
            draft: Bool? = nil,
            prerelease: Bool? = nil,
            makeLatest: GitHubContracts7.Repos.Releases.Request.Update.MakeLatest? = nil,
            discussionCategoryName: Swift.String? = nil
        ) {
            self.tagName = tagName
            self.targetCommitish = targetCommitish
            self.name = name
            self.body = body
            self.draft = draft
            self.prerelease = prerelease
            self.makeLatest = makeLatest
            self.discussionCategoryName = discussionCategoryName
        }
    }
}

extension GitHubContracts7.Repos.Releases {
    public enum Reply {}
}

extension GitHubContracts7.Repos.Releases.Reply {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}

extension GitHubContracts7.Repos.Releases.Reply {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var location: Swift.String?

        public init(location: Swift.String? = nil) {
            self.location = location
        }
    }
}

extension GitHubContracts7.Repos.Releases.Reply.ListHeaders {
    public static var names: [Swift.String] { ["Link"] }
    public static var lists: [Swift.String] { [] }
    public static var prefixes: [Swift.String] { [] }

    public init(values: Values, prefixed: [Swift.String: [Swift.String: Swift.String]]) {
        self.init(link: values.link)
    }

    public var values: Values { .init(link: link) }

    public var prefixed: [Swift.String: [Swift.String: Swift.String]] { [:] }
}

extension GitHubContracts7.Repos.Releases.Reply.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Link")
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}

extension GitHubContracts7.Repos.Releases.Request.Create.MakeLatest {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "true": .`true`
            case "false": .`false`
            case "legacy": .legacy
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .`true`: "true"
        case .`false`: "false"
        case .legacy: "legacy"
        case .other(let value): value
        }
    }
}

extension GitHubContracts7.Repos.Releases.Request.Create {
    public enum MakeLatest: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `true`
        case `false`
        case legacy
        case other(Swift.String)
    }
}

extension GitHubContracts7.Repos.Releases.Reply.CreateHeaders {
    public static var names: [Swift.String] { ["Location"] }
    public static var lists: [Swift.String] { [] }
    public static var prefixes: [Swift.String] { [] }

    public init(values: Values, prefixed: [Swift.String: [Swift.String: Swift.String]]) {
        self.init(location: values.location)
    }

    public var values: Values { .init(location: location) }

    public var prefixed: [Swift.String: [Swift.String: Swift.String]] { [:] }
}

extension GitHubContracts7.Repos.Releases.Reply.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Location")
        public var location: Swift.String?

        public init(location: Swift.String? = nil) {
            self.location = location
        }
    }
}

extension GitHubContracts7.Repos.Releases.Request.Update.MakeLatest {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "true": .`true`
            case "false": .`false`
            case "legacy": .legacy
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .`true`: "true"
        case .`false`: "false"
        case .legacy: "legacy"
        case .other(let value): value
        }
    }
}

extension GitHubContracts7.Repos.Releases.Request.Update {
    public enum MakeLatest: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `true`
        case `false`
        case legacy
        case other(Swift.String)
    }
}
