public import Byte
import Coder_Macros
public import Form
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
public import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension GitHubContracts7.Repos.Releases {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Assets: Assets.Interface, Sendable {
        public protocol Interface {
            func get(owner: Swift.String, repo: Swift.String, assetId: Int64) async throws(GitHub.Failure) -> GitHub.ReleaseAsset
            func update(owner: Swift.String, repo: Swift.String, assetId: Int64, _ request: GitHubContracts7.Repos.Releases.Assets.Request.Update) async throws(GitHub.Failure) -> GitHub.ReleaseAsset
            func delete(owner: Swift.String, repo: Swift.String, assetId: Int64) async throws(GitHub.Failure)
            func list(
                owner: Swift.String,
                repo: Swift.String,
                releaseId: Int64,
                _ query: GitHubContracts7.Repos.Releases.Assets.Request.ListQuery
            ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts7.Repos.Releases.Assets.Reply.ListHeaders, [GitHub.ReleaseAsset]>
            func create(
                owner: Swift.String,
                repo: Swift.String,
                releaseId: Int64,
                _ query: GitHubContracts7.Repos.Releases.Assets.Request.CreateQuery,
                _ request: [Byte]
            ) async throws(GitHub.Failure) -> GitHub.ReleaseAsset
        }
    }
}

extension GitHubContracts7.Repos.Releases.Assets: HTTP.Interface {}

extension GitHubContracts7.Repos.Releases.Assets.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "repos"
        \.owner
        \.repo
        "releases/assets"
        \.assetId
    }
}

extension GitHubContracts7.Repos.Releases.Assets.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "repos"
        \.owner
        \.repo
        "releases/assets"
        \.assetId
        HTTP.Body.json(GitHubContracts7.Repos.Releases.Assets.Request.Update.self)
    }
}

extension GitHubContracts7.Repos.Releases.Assets.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "repos"
        \.owner
        \.repo
        "releases/assets"
        \.assetId
    }
}

extension GitHubContracts7.Repos.Releases.Assets.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("repos/{}/{}/releases/assets/{}", "repos/{}/{}/releases/tags/{}")
        "repos"
        \.owner
        \.repo
        "releases"
        \.releaseId
        "assets"
        HTTP.Query.form(GitHubContracts7.Repos.Releases.Assets.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, GitHubContracts7.Repos.Releases.Assets.Reply.ListHeaders>, HTTP.Reply.JSON<[GitHub.ReleaseAsset].Codec>>,
            GitHub.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(GitHubContracts7.Repos.Releases.Assets.Reply.ListHeaders.self), HTTP.Reply.JSON([GitHub.ReleaseAsset].coder)), or: GitHub.Failure.refusal)
    }
}

extension GitHubContracts7.Repos.Releases.Assets.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "repos"
        \.owner
        \.repo
        "releases"
        \.releaseId
        "assets"
        HTTP.Query.form(GitHubContracts7.Repos.Releases.Assets.Request.CreateQuery.self)
        HTTP.Body.Coded(HTTP.Body.Octets())
        HTTP.Target.Origin("https://uploads.github.com")
    }
}

extension GitHubContracts7.Repos.Releases.Assets {
    public enum Request {}
}

extension GitHubContracts7.Repos.Releases.Assets.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: Swift.String?
        public var label: Swift.String?
        public var state: Swift.String?

        public init(name: Swift.String? = nil, label: Swift.String? = nil, state: Swift.String? = nil) {
            self.name = name
            self.label = label
            self.state = state
        }
    }
}

extension GitHubContracts7.Repos.Releases.Assets.Request {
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

extension GitHubContracts7.Repos.Releases.Assets.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var name: Swift.String
        public var label: Swift.String?

        public init(name: Swift.String, label: Swift.String? = nil) {
            self.name = name
            self.label = label
        }
    }
}

extension GitHubContracts7.Repos.Releases.Assets {
    public enum Reply {}
}

extension GitHubContracts7.Repos.Releases.Assets.Reply {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}

extension GitHubContracts7.Repos.Releases.Assets.Reply.ListHeaders {
    public static var names: [Swift.String] { ["Link"] }
    public static var lists: [Swift.String] { [] }
    public static var prefixes: [Swift.String] { [] }

    public init(values: Values, prefixed: [Swift.String: [Swift.String: Swift.String]]) {
        self.init(link: values.link)
    }

    public var values: Values { .init(link: link) }

    public var prefixed: [Swift.String: [Swift.String: Swift.String]] { [:] }
}

extension GitHubContracts7.Repos.Releases.Assets.Reply.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Link")
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}
