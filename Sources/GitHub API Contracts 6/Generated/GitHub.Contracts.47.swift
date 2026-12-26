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

extension GitHubContracts6.Repos {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Labels: Labels.Interface, Sendable {
        public protocol Interface {
            func list(
                owner: Swift.String,
                repo: Swift.String,
                _ query: GitHubContracts6.Repos.Labels.Request.ListQuery
            ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts6.Repos.Labels.Reply.ListHeaders, [GitHub.Label]>
            func create(
                owner: Swift.String,
                repo: Swift.String,
                _ request: GitHubContracts6.Repos.Labels.Request.Create
            ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts6.Repos.Labels.Reply.CreateHeaders, GitHub.Label>
            func get(owner: Swift.String, repo: Swift.String, name: Swift.String) async throws(GitHub.Failure) -> GitHub.Label
            func update(owner: Swift.String, repo: Swift.String, name: Swift.String, _ request: GitHubContracts6.Repos.Labels.Request.Update) async throws(GitHub.Failure) -> GitHub.Label
            func delete(owner: Swift.String, repo: Swift.String, name: Swift.String) async throws(GitHub.Failure)
        }
    }
}

extension GitHubContracts6.Repos.Labels: HTTP.Interface {}

extension GitHubContracts6.Repos.Labels.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "repos"
        \.owner
        \.repo
        "labels"
        HTTP.Query.form(GitHubContracts6.Repos.Labels.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, GitHubContracts6.Repos.Labels.Reply.ListHeaders>, HTTP.Reply.JSON<[GitHub.Label].Codec>>, GitHub.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(GitHubContracts6.Repos.Labels.Reply.ListHeaders.self), HTTP.Reply.JSON([GitHub.Label].coder)), or: GitHub.Failure.refusal)
    }
}

extension GitHubContracts6.Repos.Labels.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "repos"
        \.owner
        \.repo
        "labels"
        HTTP.Body.json(GitHubContracts6.Repos.Labels.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, GitHubContracts6.Repos.Labels.Reply.CreateHeaders>, HTTP.Reply.JSON<GitHub.Label.Codec>>, GitHub.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(GitHubContracts6.Repos.Labels.Reply.CreateHeaders.self), HTTP.Reply.JSON(GitHub.Label.coder)), or: GitHub.Failure.refusal)
    }
}

extension GitHubContracts6.Repos.Labels.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "repos"
        \.owner
        \.repo
        "labels"
        \.name
    }
}

extension GitHubContracts6.Repos.Labels.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "repos"
        \.owner
        \.repo
        "labels"
        \.name
        HTTP.Body.json(GitHubContracts6.Repos.Labels.Request.Update.self)
    }
}

extension GitHubContracts6.Repos.Labels.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "repos"
        \.owner
        \.repo
        "labels"
        \.name
    }
}

extension GitHubContracts6.Repos.Labels {
    public enum Request {}
}

extension GitHubContracts6.Repos.Labels.Request {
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

extension GitHubContracts6.Repos.Labels.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: Swift.String
        public var color: Swift.String?
        public var description: Swift.String?

        public init(name: Swift.String, color: Swift.String? = nil, description: Swift.String? = nil) {
            self.name = name
            self.color = color
            self.description = description
        }
    }
}

extension GitHubContracts6.Repos.Labels.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var newName: Swift.String?
        public var color: Swift.String?
        public var description: Swift.String?
        public var archived: Bool?

        public init(newName: Swift.String? = nil, color: Swift.String? = nil, description: Swift.String? = nil, archived: Bool? = nil) {
            self.newName = newName
            self.color = color
            self.description = description
            self.archived = archived
        }
    }
}

extension GitHubContracts6.Repos.Labels {
    public enum Reply {}
}

extension GitHubContracts6.Repos.Labels.Reply {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}

extension GitHubContracts6.Repos.Labels.Reply {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var location: Swift.String?

        public init(location: Swift.String? = nil) {
            self.location = location
        }
    }
}

extension GitHubContracts6.Repos.Labels.Reply.ListHeaders {
    public static var names: [Swift.String] { ["Link"] }
    public static var lists: [Swift.String] { [] }
    public static var prefixes: [Swift.String] { [] }

    public init(values: Values, prefixed: [Swift.String: [Swift.String: Swift.String]]) {
        self.init(link: values.link)
    }

    public var values: Values { .init(link: link) }

    public var prefixed: [Swift.String: [Swift.String: Swift.String]] { [:] }
}

extension GitHubContracts6.Repos.Labels.Reply.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Link")
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}

extension GitHubContracts6.Repos.Labels.Reply.CreateHeaders {
    public static var names: [Swift.String] { ["Location"] }
    public static var lists: [Swift.String] { [] }
    public static var prefixes: [Swift.String] { [] }

    public init(values: Values, prefixed: [Swift.String: [Swift.String: Swift.String]]) {
        self.init(location: values.location)
    }

    public var values: Values { .init(location: location) }

    public var prefixed: [Swift.String: [Swift.String: Swift.String]] { [:] }
}

extension GitHubContracts6.Repos.Labels.Reply.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Location")
        public var location: Swift.String?

        public init(location: Swift.String? = nil) {
            self.location = location
        }
    }
}
