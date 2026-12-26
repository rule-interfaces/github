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

extension GitHubContracts9.Gists {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Starred: Starred.Interface, Sendable {
        public protocol Interface {
            func list(_ query: GitHubContracts9.Gists.Starred.Request.ListQuery) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts9.Gists.Starred.Reply.ListHeaders, [GitHub.BaseGist]>
        }
    }
}

extension GitHubContracts9.Gists.Starred: HTTP.Interface {}

extension GitHubContracts9.Gists.Starred.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "gists/starred"
        HTTP.Query.form(GitHubContracts9.Gists.Starred.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, GitHubContracts9.Gists.Starred.Reply.ListHeaders>, HTTP.Reply.JSON<[GitHub.BaseGist].Codec>>, GitHub.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(GitHubContracts9.Gists.Starred.Reply.ListHeaders.self), HTTP.Reply.JSON([GitHub.BaseGist].coder)), or: GitHub.Failure.refusal)
    }
}

extension GitHubContracts9.Gists.Starred {
    public enum Request {}
}

extension GitHubContracts9.Gists.Starred.Request {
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

extension GitHubContracts9.Gists.Starred {
    public enum Reply {}
}

extension GitHubContracts9.Gists.Starred.Reply {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}

extension GitHubContracts9.Gists.Starred.Reply.ListHeaders {
    public static var names: [Swift.String] { ["Link"] }
    public static var lists: [Swift.String] { [] }
    public static var prefixes: [Swift.String] { [] }

    public init(values: Values, prefixed: [Swift.String: [Swift.String: Swift.String]]) {
        self.init(link: values.link)
    }

    public var values: Values { .init(link: link) }

    public var prefixed: [Swift.String: [Swift.String: Swift.String]] { [:] }
}

extension GitHubContracts9.Gists.Starred.Reply.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Link")
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}
