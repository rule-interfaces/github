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
public import JSON_Macros

extension GitHubContracts10.User {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Emails: Emails.Interface, Sendable {
        public protocol Interface {
            func list(_ query: GitHubContracts10.User.Emails.Request.ListQuery) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts10.User.Emails.Reply.ListHeaders, [GitHub.Email]>
            func create(_ request: GitHubContracts10.User.Emails.Request.CreateBody) async throws(GitHub.Failure) -> [GitHub.Email]
            func delete() async throws(GitHub.Failure)
        }
    }
}

extension GitHubContracts10.User.Emails: HTTP.Interface {}

extension GitHubContracts10.User.Emails.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "user/emails"
        HTTP.Query.form(GitHubContracts10.User.Emails.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, GitHubContracts10.User.Emails.Reply.ListHeaders>, HTTP.Reply.JSON<[GitHub.Email].Codec>>, GitHub.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(GitHubContracts10.User.Emails.Reply.ListHeaders.self), HTTP.Reply.JSON([GitHub.Email].coder)), or: GitHub.Failure.refusal)
    }
}

extension GitHubContracts10.User.Emails.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "user/emails"
        HTTP.Body.json(GitHubContracts10.User.Emails.Request.CreateBody.self)
    }
}

extension GitHubContracts10.User.Emails.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "user/emails"
    }
}

extension GitHubContracts10.User.Emails {
    public enum Request {}
}

extension GitHubContracts10.User.Emails.Request {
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

extension GitHubContracts10.User.Emails.Request {
    public enum CreateBody: Hashable, Sendable, JSON.Coded {
        indirect case object(GitHubContracts10.User.Emails.Request.CreateBody.Object)
        indirect case list([Swift.String])
        indirect case text(Swift.String)
        case other(JSON)
    }
}

extension GitHubContracts10.User.Emails {
    public enum Reply {}
}

extension GitHubContracts10.User.Emails.Reply {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}

extension GitHubContracts10.User.Emails.Reply.ListHeaders {
    public static var names: [Swift.String] { ["Link"] }
    public static var lists: [Swift.String] { [] }
    public static var prefixes: [Swift.String] { [] }

    public init(values: Values, prefixed: [Swift.String: [Swift.String: Swift.String]]) {
        self.init(link: values.link)
    }

    public var values: Values { .init(link: link) }

    public var prefixed: [Swift.String: [Swift.String: Swift.String]] { [:] }
}

extension GitHubContracts10.User.Emails.Reply.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Link")
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}

extension GitHubContracts10.User.Emails.Request.CreateBody {
    public static var coder: GitHub.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && GitHub.has(json, ["emails"]) { return .object(try GitHubContracts10.User.Emails.Request.CreateBody.Object.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(Swift.String.coder).parse(json: json)) }
                if json.isString { return .text(try Swift.String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try GitHubContracts10.User.Emails.Request.CreateBody.Object.coder.json(value)
                case .list(let value): try JSON.Array(Swift.String.coder).json(value)
                case .text(let value): try Swift.String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension GitHubContracts10.User.Emails.Request.CreateBody {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var emails: [Swift.String]

        public init(emails: [Swift.String]) {
            self.emails = emails
        }
    }
}
