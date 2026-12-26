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

extension GitHubContracts4.Repos.Actions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Variables: Variables.Interface, Sendable {
        public protocol Interface {
            func list(
                owner: Swift.String,
                repo: Swift.String,
                _ query: GitHubContracts4.Repos.Actions.Variables.Request.ListQuery
            ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts4.Repos.Actions.Variables.Reply.ListHeaders, GitHubContracts4.Repos.Actions.Variables.Reply.List>
            func create(owner: Swift.String, repo: Swift.String, _ request: GitHubContracts4.Repos.Actions.Variables.Request.Create) async throws(GitHub.Failure)
            func get(owner: Swift.String, repo: Swift.String, name: Swift.String) async throws(GitHub.Failure) -> GitHub.ActionsVariable
            func update(owner: Swift.String, repo: Swift.String, name: Swift.String, _ request: GitHubContracts4.Repos.Actions.Variables.Request.Update) async throws(GitHub.Failure)
            func delete(owner: Swift.String, repo: Swift.String, name: Swift.String) async throws(GitHub.Failure)
        }
    }
}

extension GitHubContracts4.Repos.Actions.Variables: HTTP.Interface {}

extension GitHubContracts4.Repos.Actions.Variables.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "repos"
        \.owner
        \.repo
        "actions/variables"
        HTTP.Query.form(GitHubContracts4.Repos.Actions.Variables.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, GitHubContracts4.Repos.Actions.Variables.Reply.ListHeaders>,
                HTTP.Reply.JSON<GitHubContracts4.Repos.Actions.Variables.Reply.List.Codec>
            >,
            GitHub.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(GitHubContracts4.Repos.Actions.Variables.Reply.ListHeaders.self), HTTP.Reply.JSON(GitHubContracts4.Repos.Actions.Variables.Reply.List.coder)),
            or: GitHub.Failure.refusal
        )
    }
}

extension GitHubContracts4.Repos.Actions.Variables.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "repos"
        \.owner
        \.repo
        "actions/variables"
        HTTP.Body.json(GitHubContracts4.Repos.Actions.Variables.Request.Create.self)
    }
}

extension GitHubContracts4.Repos.Actions.Variables.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "repos"
        \.owner
        \.repo
        "actions/variables"
        \.name
    }
}

extension GitHubContracts4.Repos.Actions.Variables.Update: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "repos"
        \.owner
        \.repo
        "actions/variables"
        \.name
        HTTP.Body.json(GitHubContracts4.Repos.Actions.Variables.Request.Update.self)
    }
}

extension GitHubContracts4.Repos.Actions.Variables.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "repos"
        \.owner
        \.repo
        "actions/variables"
        \.name
    }
}

extension GitHubContracts4.Repos.Actions.Variables {
    public enum Request {}
}

extension GitHubContracts4.Repos.Actions.Variables.Request {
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

extension GitHubContracts4.Repos.Actions.Variables.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: Swift.String
        public var value: Swift.String

        public init(name: Swift.String, value: Swift.String) {
            self.name = name
            self.value = value
        }
    }
}

extension GitHubContracts4.Repos.Actions.Variables.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: Swift.String?
        public var value: Swift.String?

        public init(name: Swift.String? = nil, value: Swift.String? = nil) {
            self.name = name
            self.value = value
        }
    }
}

extension GitHubContracts4.Repos.Actions.Variables {
    public enum Reply {}
}

extension GitHubContracts4.Repos.Actions.Variables.Reply {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}

extension GitHubContracts4.Repos.Actions.Variables.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var totalCount: Int64
        public var variables: [GitHub.ActionsVariable]

        public init(totalCount: Int64, variables: [GitHub.ActionsVariable]) {
            self.totalCount = totalCount
            self.variables = variables
        }
    }
}

extension GitHubContracts4.Repos.Actions.Variables.Reply.ListHeaders {
    public static var names: [Swift.String] { ["Link"] }
    public static var lists: [Swift.String] { [] }
    public static var prefixes: [Swift.String] { [] }

    public init(values: Values, prefixed: [Swift.String: [Swift.String: Swift.String]]) {
        self.init(link: values.link)
    }

    public var values: Values { .init(link: link) }

    public var prefixed: [Swift.String: [Swift.String: Swift.String]] { [:] }
}

extension GitHubContracts4.Repos.Actions.Variables.Reply.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Link")
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}
