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

extension GitHubContracts6.Repos.Issues {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct IssueFieldValues: IssueFieldValues.Interface, Sendable {
        public protocol Interface {
            func list(
                owner: Swift.String,
                repo: Swift.String,
                issueNumber: Int64,
                _ query: GitHubContracts6.Repos.Issues.IssueFieldValues.Request.ListQuery
            ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts6.Repos.Issues.IssueFieldValues.Reply.ListHeaders, [GitHub.IssueFieldValue]>
            func create(
                owner: Swift.String,
                repo: Swift.String,
                issueNumber: Int64,
                _ request: GitHubContracts6.Repos.Issues.IssueFieldValues.Request.Create
            ) async throws(GitHub.Failure) -> [GitHub.IssueFieldValue]
            func replace(
                owner: Swift.String,
                repo: Swift.String,
                issueNumber: Int64,
                _ request: GitHubContracts6.Repos.Issues.IssueFieldValues.Request.Replace
            ) async throws(GitHub.Failure) -> [GitHub.IssueFieldValue]
            func delete(owner: Swift.String, repo: Swift.String, issueNumber: Int64, issueFieldId: Int64) async throws(GitHub.Failure)
        }
    }
}

extension GitHubContracts6.Repos.Issues.IssueFieldValues: HTTP.Interface {}

extension GitHubContracts6.Repos.Issues.IssueFieldValues.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("repos/{}/{}/issues/comments/{}", "repos/{}/{}/issues/events/{}")
        "repos"
        \.owner
        \.repo
        "issues"
        \.issueNumber
        "issue-field-values"
        HTTP.Query.form(GitHubContracts6.Repos.Issues.IssueFieldValues.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, GitHubContracts6.Repos.Issues.IssueFieldValues.Reply.ListHeaders>, HTTP.Reply.JSON<[GitHub.IssueFieldValue].Codec>>,
            GitHub.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(GitHubContracts6.Repos.Issues.IssueFieldValues.Reply.ListHeaders.self), HTTP.Reply.JSON([GitHub.IssueFieldValue].coder)), or: GitHub.Failure.refusal)
    }
}

extension GitHubContracts6.Repos.Issues.IssueFieldValues.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "repos"
        \.owner
        \.repo
        "issues"
        \.issueNumber
        "issue-field-values"
        HTTP.Body.json(GitHubContracts6.Repos.Issues.IssueFieldValues.Request.Create.self)
    }
}

extension GitHubContracts6.Repos.Issues.IssueFieldValues.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "repos"
        \.owner
        \.repo
        "issues"
        \.issueNumber
        "issue-field-values"
        HTTP.Body.json(GitHubContracts6.Repos.Issues.IssueFieldValues.Request.Replace.self)
    }
}

extension GitHubContracts6.Repos.Issues.IssueFieldValues.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        HTTP.Segments.Except("repos/{}/{}/issues/comments/{}/pin")
        "repos"
        \.owner
        \.repo
        "issues"
        \.issueNumber
        "issue-field-values"
        \.issueFieldId
    }
}

extension GitHubContracts6.Repos.Issues.IssueFieldValues {
    public enum Request {}
}

extension GitHubContracts6.Repos.Issues.IssueFieldValues.Request {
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

extension GitHubContracts6.Repos.Issues.IssueFieldValues.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var issueFieldValues: [GitHubContracts6.Repos.Issues.IssueFieldValues.Request.Create.IssueFieldValues]?

        public init(issueFieldValues: [GitHubContracts6.Repos.Issues.IssueFieldValues.Request.Create.IssueFieldValues]? = nil) {
            self.issueFieldValues = issueFieldValues
        }
    }
}

extension GitHubContracts6.Repos.Issues.IssueFieldValues.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var issueFieldValues: [GitHubContracts6.Repos.Issues.IssueFieldValues.Request.Replace.IssueFieldValues]?

        public init(issueFieldValues: [GitHubContracts6.Repos.Issues.IssueFieldValues.Request.Replace.IssueFieldValues]? = nil) {
            self.issueFieldValues = issueFieldValues
        }
    }
}

extension GitHubContracts6.Repos.Issues.IssueFieldValues {
    public enum Reply {}
}

extension GitHubContracts6.Repos.Issues.IssueFieldValues.Reply {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}

extension GitHubContracts6.Repos.Issues.IssueFieldValues.Reply.ListHeaders {
    public static var names: [Swift.String] { ["Link"] }
    public static var lists: [Swift.String] { [] }
    public static var prefixes: [Swift.String] { [] }

    public init(values: Values, prefixed: [Swift.String: [Swift.String: Swift.String]]) {
        self.init(link: values.link)
    }

    public var values: Values { .init(link: link) }

    public var prefixed: [Swift.String: [Swift.String: Swift.String]] { [:] }
}

extension GitHubContracts6.Repos.Issues.IssueFieldValues.Reply.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Link")
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}

extension GitHubContracts6.Repos.Issues.IssueFieldValues.Request.Create.IssueFieldValues.Value {
    public static var coder: GitHub.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try Swift.String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(Swift.String.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try Swift.String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .list(let value): try JSON.Array(Swift.String.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension GitHubContracts6.Repos.Issues.IssueFieldValues.Request.Create.IssueFieldValues {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case text(Swift.String)
        indirect case number(Double)
        indirect case list([Swift.String])
        case other(JSON)
    }
}

extension GitHubContracts6.Repos.Issues.IssueFieldValues.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueFieldValues: Hashable, Sendable, JSON.Coded {
        public var fieldId: Int64
        public var value: GitHubContracts6.Repos.Issues.IssueFieldValues.Request.Create.IssueFieldValues.Value

        public init(fieldId: Int64, value: GitHubContracts6.Repos.Issues.IssueFieldValues.Request.Create.IssueFieldValues.Value) {
            self.fieldId = fieldId
            self.value = value
        }
    }
}

extension GitHubContracts6.Repos.Issues.IssueFieldValues.Request.Replace.IssueFieldValues.Value {
    public static var coder: GitHub.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try Swift.String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try Swift.String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension GitHubContracts6.Repos.Issues.IssueFieldValues.Request.Replace.IssueFieldValues {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case text(Swift.String)
        indirect case number(Double)
        case other(JSON)
    }
}

extension GitHubContracts6.Repos.Issues.IssueFieldValues.Request.Replace {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueFieldValues: Hashable, Sendable, JSON.Coded {
        public var fieldId: Int64
        public var value: GitHubContracts6.Repos.Issues.IssueFieldValues.Request.Replace.IssueFieldValues.Value

        public init(fieldId: Int64, value: GitHubContracts6.Repos.Issues.IssueFieldValues.Request.Replace.IssueFieldValues.Value) {
            self.fieldId = fieldId
            self.value = value
        }
    }
}
