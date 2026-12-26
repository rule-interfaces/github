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

extension GitHubContracts9 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Organizations: Organizations.Interface, Sendable {
        public protocol Interface {
            var actions: GitHubContracts9.Organizations.Actions { get }
            var settings: GitHubContracts9.Organizations.Settings { get }
            func list(
                _ query: GitHubContracts9.Organizations.Request.ListQuery
            ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts9.Organizations.Reply.ListHeaders, [GitHub.OrganizationSimple]>
        }
    }
}

extension GitHubContracts9.Organizations: HTTP.Interface {}

extension GitHubContracts9.Organizations.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "organizations"
        HTTP.Query.form(GitHubContracts9.Organizations.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, GitHubContracts9.Organizations.Reply.ListHeaders>, HTTP.Reply.JSON<[GitHub.OrganizationSimple].Codec>>,
            GitHub.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(GitHubContracts9.Organizations.Reply.ListHeaders.self), HTTP.Reply.JSON([GitHub.OrganizationSimple].coder)), or: GitHub.Failure.refusal)
    }
}

extension GitHubContracts9.Organizations {
    public enum Request {}
}

extension GitHubContracts9.Organizations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var since: Int64?
        public var perPage: Int64?

        public init(since: Int64? = nil, perPage: Int64? = nil) {
            self.since = since
            self.perPage = perPage
        }
    }
}

extension GitHubContracts9.Organizations {
    public enum Reply {}
}

extension GitHubContracts9.Organizations.Reply {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}

extension GitHubContracts9.Organizations.Reply.ListHeaders {
    public static var names: [Swift.String] { ["Link"] }
    public static var lists: [Swift.String] { [] }
    public static var prefixes: [Swift.String] { [] }

    public init(values: Values, prefixed: [Swift.String: [Swift.String: Swift.String]]) {
        self.init(link: values.link)
    }

    public var values: Values { .init(link: link) }

    public var prefixed: [Swift.String: [Swift.String: Swift.String]] { [:] }
}

extension GitHubContracts9.Organizations.Reply.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Link")
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}
