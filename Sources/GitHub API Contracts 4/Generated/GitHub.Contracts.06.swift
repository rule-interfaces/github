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
import JSON

extension GitHubContracts4.Repos.Actions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Caches: Caches.Interface, Sendable {
        public protocol Interface {
            func list(
                owner: Swift.String,
                repo: Swift.String,
                _ query: GitHubContracts4.Repos.Actions.Caches.Request.ListQuery
            ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts4.Repos.Actions.Caches.Reply.ListHeaders, GitHub.ActionsCacheList>
            func delete(owner: Swift.String, repo: Swift.String, _ query: GitHubContracts4.Repos.Actions.Caches.Request.DeleteOwnerRepoQuery) async throws(GitHub.Failure) -> GitHub.ActionsCacheList
            func delete(owner: Swift.String, repo: Swift.String, cacheId: Int64) async throws(GitHub.Failure)
        }
    }
}

extension GitHubContracts4.Repos.Actions.Caches: HTTP.Interface {}

extension GitHubContracts4.Repos.Actions.Caches.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "repos"
        \.owner
        \.repo
        "actions/caches"
        HTTP.Query.form(GitHubContracts4.Repos.Actions.Caches.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, GitHubContracts4.Repos.Actions.Caches.Reply.ListHeaders>, HTTP.Reply.JSON<GitHub.ActionsCacheList.Codec>>,
            GitHub.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(GitHubContracts4.Repos.Actions.Caches.Reply.ListHeaders.self), HTTP.Reply.JSON(GitHub.ActionsCacheList.coder)), or: GitHub.Failure.refusal)
    }
}

extension GitHubContracts4.Repos.Actions.Caches.DeleteOwnerRepoQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "repos"
        \.owner
        \.repo
        "actions/caches"
        HTTP.Query.form(GitHubContracts4.Repos.Actions.Caches.Request.DeleteOwnerRepoQuery.self)
    }
}

extension GitHubContracts4.Repos.Actions.Caches.DeleteOwnerRepoCacheId: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "repos"
        \.owner
        \.repo
        "actions/caches"
        \.cacheId
    }
}

extension GitHubContracts4.Repos.Actions.Caches {
    public enum Request {}
}

extension GitHubContracts4.Repos.Actions.Caches.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var perPage: Int64?
        public var page: Int64?
        public var ref: Swift.String?
        public var key: Swift.String?
        public var sort: GitHubContracts4.Repos.Actions.Caches.Request.ListQuery.Sort?
        public var direction: GitHubContracts4.Repos.Actions.Caches.Request.ListQuery.Direction?

        public init(
            perPage: Int64? = nil,
            page: Int64? = nil,
            ref: Swift.String? = nil,
            key: Swift.String? = nil,
            sort: GitHubContracts4.Repos.Actions.Caches.Request.ListQuery.Sort? = nil,
            direction: GitHubContracts4.Repos.Actions.Caches.Request.ListQuery.Direction? = nil
        ) {
            self.perPage = perPage
            self.page = page
            self.ref = ref
            self.key = key
            self.sort = sort
            self.direction = direction
        }
    }
}

extension GitHubContracts4.Repos.Actions.Caches.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteOwnerRepoQuery: Hashable, Sendable, Form.Coded {
        public var key: Swift.String
        public var ref: Swift.String?

        public init(key: Swift.String, ref: Swift.String? = nil) {
            self.key = key
            self.ref = ref
        }
    }
}

extension GitHubContracts4.Repos.Actions.Caches {
    public enum Reply {}
}

extension GitHubContracts4.Repos.Actions.Caches.Reply {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}

extension GitHubContracts4.Repos.Actions.Caches.Request.ListQuery.Sort {
    public var description: Swift.String { rawValue }
}

extension GitHubContracts4.Repos.Actions.Caches.Request.ListQuery.Direction {
    public var description: Swift.String { rawValue }
}

extension GitHubContracts4.Repos.Actions.Caches.Request.ListQuery {
    public enum Sort: Swift.String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case createdAt = "created_at"
        case lastAccessedAt = "last_accessed_at"
        case sizeInBytes = "size_in_bytes"
    }
}

extension GitHubContracts4.Repos.Actions.Caches.Request.ListQuery {
    public enum Direction: Swift.String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension GitHubContracts4.Repos.Actions.Caches.Reply.ListHeaders {
    public static var names: [Swift.String] { ["Link"] }
    public static var lists: [Swift.String] { [] }
    public static var prefixes: [Swift.String] { [] }

    public init(values: Values, prefixed: [Swift.String: [Swift.String: Swift.String]]) {
        self.init(link: values.link)
    }

    public var values: Values { .init(link: link) }

    public var prefixed: [Swift.String: [Swift.String: Swift.String]] { [:] }
}

extension GitHubContracts4.Repos.Actions.Caches.Reply.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Link")
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}
