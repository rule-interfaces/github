public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import GitHub
public import GitHub_Types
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

extension GitHubContracts6.Repos {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Notifications: Notifications.Interface, Sendable {
        public protocol Interface {
            func list(
                owner: Swift.String,
                repo: Swift.String,
                _ query: GitHubContracts6.Repos.Notifications.Request.ListQuery
            ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts6.Repos.Notifications.Reply.ListHeaders, [GitHub.Thread]>
            func replace(
                owner: Swift.String,
                repo: Swift.String,
                _ request: GitHubContracts6.Repos.Notifications.Request.Replace
            ) async throws(GitHub.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, GitHubContracts6.Repos.Notifications.Reply.Replace?>
        }
    }
}

extension GitHubContracts6.Repos.Notifications: HTTP.Interface {}

extension GitHubContracts6.Repos.Notifications.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "repos"
        \.owner
        \.repo
        "notifications"
        HTTP.Query.form(GitHubContracts6.Repos.Notifications.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, GitHubContracts6.Repos.Notifications.Reply.ListHeaders>, HTTP.Reply.JSON<[GitHub.Thread].Codec>>,
            GitHub.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(GitHubContracts6.Repos.Notifications.Reply.ListHeaders.self), HTTP.Reply.JSON([GitHub.Thread].coder)), or: GitHub.Failure.refusal)
    }
}

extension GitHubContracts6.Repos.Notifications.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "repos"
        \.owner
        \.repo
        "notifications"
        HTTP.Body.json(GitHubContracts6.Repos.Notifications.Request.Replace.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.Optional<HTTP.Reply.JSON<GitHubContracts6.Repos.Notifications.Reply.Replace.Codec>>>, GitHub.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.Optional(HTTP.Reply.JSON(GitHubContracts6.Repos.Notifications.Reply.Replace.coder))), or: GitHub.Failure.refusal)
    }
}

extension GitHubContracts6.Repos.Notifications {
    public enum Request {}
}

extension GitHubContracts6.Repos.Notifications.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var all: Bool?
        public var isDone: Bool?
        public var participating: Bool?
        public var since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var before: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var perPage: Int64?
        public var page: Int64?

        public init(
            all: Bool? = nil,
            isDone: Bool? = nil,
            participating: Bool? = nil,
            since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            before: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            perPage: Int64? = nil,
            page: Int64? = nil
        ) {
            self.all = all
            self.isDone = isDone
            self.participating = participating
            self.since = since
            self.before = before
            self.perPage = perPage
            self.page = page
        }
    }
}

extension GitHubContracts6.Repos.Notifications.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var lastReadAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(lastReadAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.lastReadAt = lastReadAt
        }
    }
}

extension GitHubContracts6.Repos.Notifications {
    public enum Reply {}
}

extension GitHubContracts6.Repos.Notifications.Reply {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}

extension GitHubContracts6.Repos.Notifications.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var message: Swift.String?
        public var url: Swift.String?

        public init(message: Swift.String? = nil, url: Swift.String? = nil) {
            self.message = message
            self.url = url
        }
    }
}

extension GitHubContracts6.Repos.Notifications.Reply.ListHeaders {
    public static var names: [Swift.String] { ["Link"] }
    public static var lists: [Swift.String] { [] }
    public static var prefixes: [Swift.String] { [] }

    public init(values: Values, prefixed: [Swift.String: [Swift.String: Swift.String]]) {
        self.init(link: values.link)
    }

    public var values: Values { .init(link: link) }

    public var prefixed: [Swift.String: [Swift.String: Swift.String]] { [:] }
}

extension GitHubContracts6.Repos.Notifications.Reply.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Link")
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}
