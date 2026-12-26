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

extension GitHubContracts5.Repos.Environments {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Variables: Variables.Interface, Sendable {
        public protocol Interface {
            func list(
                owner: Swift.String,
                repo: Swift.String,
                environmentName: Swift.String,
                _ query: GitHubContracts5.Repos.Environments.Variables.Request.ListQuery
            ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts5.Repos.Environments.Variables.Reply.ListHeaders, GitHubContracts5.Repos.Environments.Variables.Reply.List>
            func create(owner: Swift.String, repo: Swift.String, environmentName: Swift.String, _ request: GitHubContracts5.Repos.Environments.Variables.Request.Create) async throws(GitHub.Failure)
            func get(owner: Swift.String, repo: Swift.String, environmentName: Swift.String, name: Swift.String) async throws(GitHub.Failure) -> GitHub.ActionsVariable
            func update(
                owner: Swift.String,
                repo: Swift.String,
                environmentName: Swift.String,
                name: Swift.String,
                _ request: GitHubContracts5.Repos.Environments.Variables.Request.Update
            ) async throws(GitHub.Failure)
            func delete(owner: Swift.String, repo: Swift.String, environmentName: Swift.String, name: Swift.String) async throws(GitHub.Failure)
        }
    }
}

extension GitHubContracts5.Repos.Environments.Variables: HTTP.Interface {}

extension GitHubContracts5.Repos.Environments.Variables.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "repos"
        \.owner
        \.repo
        "environments"
        \.environmentName
        "variables"
        HTTP.Query.form(GitHubContracts5.Repos.Environments.Variables.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, GitHubContracts5.Repos.Environments.Variables.Reply.ListHeaders>,
                HTTP.Reply.JSON<GitHubContracts5.Repos.Environments.Variables.Reply.List.Codec>
            >,
            GitHub.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(GitHubContracts5.Repos.Environments.Variables.Reply.ListHeaders.self), HTTP.Reply.JSON(GitHubContracts5.Repos.Environments.Variables.Reply.List.coder)),
            or: GitHub.Failure.refusal
        )
    }
}

extension GitHubContracts5.Repos.Environments.Variables.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "repos"
        \.owner
        \.repo
        "environments"
        \.environmentName
        "variables"
        HTTP.Body.json(GitHubContracts5.Repos.Environments.Variables.Request.Create.self)
    }
}

extension GitHubContracts5.Repos.Environments.Variables.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "repos"
        \.owner
        \.repo
        "environments"
        \.environmentName
        "variables"
        \.name
    }
}

extension GitHubContracts5.Repos.Environments.Variables.Update: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "repos"
        \.owner
        \.repo
        "environments"
        \.environmentName
        "variables"
        \.name
        HTTP.Body.json(GitHubContracts5.Repos.Environments.Variables.Request.Update.self)
    }
}

extension GitHubContracts5.Repos.Environments.Variables.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "repos"
        \.owner
        \.repo
        "environments"
        \.environmentName
        "variables"
        \.name
    }
}

extension GitHubContracts5.Repos.Environments.Variables {
    public enum Request {}
}

extension GitHubContracts5.Repos.Environments.Variables.Request {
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

extension GitHubContracts5.Repos.Environments.Variables.Request {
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

extension GitHubContracts5.Repos.Environments.Variables.Request {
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

extension GitHubContracts5.Repos.Environments.Variables {
    public enum Reply {}
}

extension GitHubContracts5.Repos.Environments.Variables.Reply {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}

extension GitHubContracts5.Repos.Environments.Variables.Reply {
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

extension GitHubContracts5.Repos.Environments.Variables.Reply.ListHeaders {
    public static var names: [Swift.String] { ["Link"] }
    public static var lists: [Swift.String] { [] }
    public static var prefixes: [Swift.String] { [] }

    public init(values: Values, prefixed: [Swift.String: [Swift.String: Swift.String]]) {
        self.init(link: values.link)
    }

    public var values: Values { .init(link: link) }

    public var prefixed: [Swift.String: [Swift.String: Swift.String]] { [:] }
}

extension GitHubContracts5.Repos.Environments.Variables.Reply.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Link")
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}
