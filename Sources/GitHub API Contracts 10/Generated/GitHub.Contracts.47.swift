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

extension GitHubContracts10.Users.ProjectsV2.Views {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Items: Items.Interface, Sendable {
        public protocol Interface {
            func list(
                username: Swift.String,
                projectNumber: Int64,
                viewNumber: Int64,
                _ query: GitHubContracts10.Users.ProjectsV2.Views.Items.Request.ListQuery
            ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts10.Users.ProjectsV2.Views.Items.Reply.ListHeaders, [GitHub.ProjectsV2ItemWithContent]>
        }
    }
}

extension GitHubContracts10.Users.ProjectsV2.Views.Items: HTTP.Interface {}

extension GitHubContracts10.Users.ProjectsV2.Views.Items.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "users"
        \.username
        "projectsV2"
        \.projectNumber
        "views"
        \.viewNumber
        "items"
        HTTP.Query.form(GitHubContracts10.Users.ProjectsV2.Views.Items.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, GitHubContracts10.Users.ProjectsV2.Views.Items.Reply.ListHeaders>, HTTP.Reply.JSON<[GitHub.ProjectsV2ItemWithContent].Codec>>,
            GitHub.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(GitHubContracts10.Users.ProjectsV2.Views.Items.Reply.ListHeaders.self), HTTP.Reply.JSON([GitHub.ProjectsV2ItemWithContent].coder)),
            or: GitHub.Failure.refusal
        )
    }
}

extension GitHubContracts10.Users.ProjectsV2.Views.Items {
    public enum Request {}
}

extension GitHubContracts10.Users.ProjectsV2.Views.Items.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var fields: GitHubContracts10.Users.ProjectsV2.Views.Items.Request.ListQuery.FieldsValue?
        public var before: Swift.String?
        public var after: Swift.String?
        public var perPage: Int64?

        public init(fields: GitHubContracts10.Users.ProjectsV2.Views.Items.Request.ListQuery.FieldsValue? = nil, before: Swift.String? = nil, after: Swift.String? = nil, perPage: Int64? = nil) {
            self.fields = fields
            self.before = before
            self.after = after
            self.perPage = perPage
        }
    }
}

extension GitHubContracts10.Users.ProjectsV2.Views.Items {
    public enum Reply {}
}

extension GitHubContracts10.Users.ProjectsV2.Views.Items.Reply {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}

extension GitHubContracts10.Users.ProjectsV2.Views.Items.Request.ListQuery.FieldsValue {
    public static var fields: GitHub.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = GitHub.read(Form.Repeated(Swift.String.fields), node) { return .list(value) }
                if let value = GitHub.read(Swift.String.fields, node) { return .text(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .list(let value): try Form.Repeated(Swift.String.fields).serialize(value, into: &node)
                case .text(let value): try Swift.String.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension GitHubContracts10.Users.ProjectsV2.Views.Items.Request.ListQuery {
    public indirect enum FieldsValue: Hashable, Sendable, Form.Coded {
        case text(Swift.String)
        case list([Swift.String])
    }
}

extension GitHubContracts10.Users.ProjectsV2.Views.Items.Reply.ListHeaders {
    public static var names: [Swift.String] { ["Link"] }
    public static var lists: [Swift.String] { [] }
    public static var prefixes: [Swift.String] { [] }

    public init(values: Values, prefixed: [Swift.String: [Swift.String: Swift.String]]) {
        self.init(link: values.link)
    }

    public var values: Values { .init(link: link) }

    public var prefixed: [Swift.String: [Swift.String: Swift.String]] { [:] }
}

extension GitHubContracts10.Users.ProjectsV2.Views.Items.Reply.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Link")
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}
