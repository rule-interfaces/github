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

extension GitHubContracts3.Orgs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ProjectsV2: ProjectsV2.Interface, Sendable {
        public protocol Interface {
            var fields: GitHubContracts3.Orgs.ProjectsV2.Fields { get }
            var items: GitHubContracts3.Orgs.ProjectsV2.Items { get }
            var views: GitHubContracts3.Orgs.ProjectsV2.Views { get }
            func list(
                org: Swift.String,
                _ query: GitHubContracts3.Orgs.ProjectsV2.Request.ListQuery
            ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts3.Orgs.ProjectsV2.Reply.ListHeaders, [GitHub.ProjectsV2]>
            func get(org: Swift.String, projectNumber: Int64) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts3.Orgs.ProjectsV2.Reply.GetHeaders, GitHub.ProjectsV2>
            func drafts(org: Swift.String, projectNumber: Int64, _ request: GitHubContracts3.Orgs.ProjectsV2.Request.Drafts) async throws(GitHub.Failure) -> GitHub.ProjectsV2ItemSimple
        }
    }
}

extension GitHubContracts3.Orgs.ProjectsV2: HTTP.Interface {}

extension GitHubContracts3.Orgs.ProjectsV2.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "orgs"
        \.org
        "projectsV2"
        HTTP.Query.form(GitHubContracts3.Orgs.ProjectsV2.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, GitHubContracts3.Orgs.ProjectsV2.Reply.ListHeaders>, HTTP.Reply.JSON<[GitHub.ProjectsV2].Codec>>,
            GitHub.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(GitHubContracts3.Orgs.ProjectsV2.Reply.ListHeaders.self), HTTP.Reply.JSON([GitHub.ProjectsV2].coder)), or: GitHub.Failure.refusal)
    }
}

extension GitHubContracts3.Orgs.ProjectsV2.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "orgs"
        \.org
        "projectsV2"
        \.projectNumber
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, GitHubContracts3.Orgs.ProjectsV2.Reply.GetHeaders>, HTTP.Reply.JSON<GitHub.ProjectsV2.Codec>>, GitHub.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(GitHubContracts3.Orgs.ProjectsV2.Reply.GetHeaders.self), HTTP.Reply.JSON(GitHub.ProjectsV2.coder)), or: GitHub.Failure.refusal)
    }
}

extension GitHubContracts3.Orgs.ProjectsV2.Drafts: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "orgs"
        \.org
        "projectsV2"
        \.projectNumber
        "drafts"
        HTTP.Body.json(GitHubContracts3.Orgs.ProjectsV2.Request.Drafts.self)
    }
}

extension GitHubContracts3.Orgs.ProjectsV2 {
    public enum Request {}
}

extension GitHubContracts3.Orgs.ProjectsV2.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var q: Swift.String?
        public var before: Swift.String?
        public var after: Swift.String?
        public var perPage: Int64?

        public init(q: Swift.String? = nil, before: Swift.String? = nil, after: Swift.String? = nil, perPage: Int64? = nil) {
            self.q = q
            self.before = before
            self.after = after
            self.perPage = perPage
        }
    }
}

extension GitHubContracts3.Orgs.ProjectsV2.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Drafts: Hashable, Sendable, JSON.Coded {
        public var title: Swift.String
        public var body: Swift.String?

        public init(title: Swift.String, body: Swift.String? = nil) {
            self.title = title
            self.body = body
        }
    }
}

extension GitHubContracts3.Orgs.ProjectsV2 {
    public enum Reply {}
}

extension GitHubContracts3.Orgs.ProjectsV2.Reply {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}

extension GitHubContracts3.Orgs.ProjectsV2.Reply {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}

extension GitHubContracts3.Orgs.ProjectsV2.Reply.ListHeaders {
    public static var names: [Swift.String] { ["Link"] }
    public static var lists: [Swift.String] { [] }
    public static var prefixes: [Swift.String] { [] }

    public init(values: Values, prefixed: [Swift.String: [Swift.String: Swift.String]]) {
        self.init(link: values.link)
    }

    public var values: Values { .init(link: link) }

    public var prefixed: [Swift.String: [Swift.String: Swift.String]] { [:] }
}

extension GitHubContracts3.Orgs.ProjectsV2.Reply.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Link")
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}

extension GitHubContracts3.Orgs.ProjectsV2.Reply.GetHeaders {
    public static var names: [Swift.String] { ["Link"] }
    public static var lists: [Swift.String] { [] }
    public static var prefixes: [Swift.String] { [] }

    public init(values: Values, prefixed: [Swift.String: [Swift.String: Swift.String]]) {
        self.init(link: values.link)
    }

    public var values: Values { .init(link: link) }

    public var prefixed: [Swift.String: [Swift.String: Swift.String]] { [:] }
}

extension GitHubContracts3.Orgs.ProjectsV2.Reply.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Link")
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}
