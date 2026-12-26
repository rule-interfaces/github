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

extension GitHubContracts8.Agents.Repos {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AutomationTags: AutomationTags.Interface, Sendable {
        public protocol Interface {
            func list(
                owner: Swift.String,
                repo: Swift.String,
                _ query: GitHubContracts8.Agents.Repos.AutomationTags.Request.ListQuery
            ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts8.Agents.Repos.AutomationTags.Reply.ListHeaders, GitHubContracts8.Agents.Repos.AutomationTags.Reply.List>
            func create(
                owner: Swift.String,
                repo: Swift.String,
                _ request: GitHubContracts8.Agents.Repos.AutomationTags.Request.Create
            ) async throws(GitHub.Failure) -> GitHubContracts8.Agents.Repos.AutomationTags.Reply.Create
            func get(owner: Swift.String, repo: Swift.String, tagId: Swift.String) async throws(GitHub.Failure) -> GitHubContracts8.Agents.Repos.AutomationTags.Reply.Get
            func update(
                owner: Swift.String,
                repo: Swift.String,
                tagId: Swift.String,
                _ request: GitHubContracts8.Agents.Repos.AutomationTags.Request.Update
            ) async throws(GitHub.Failure) -> GitHubContracts8.Agents.Repos.AutomationTags.Reply.Update
            func delete(owner: Swift.String, repo: Swift.String, tagId: Swift.String, _ query: GitHubContracts8.Agents.Repos.AutomationTags.Request.DeleteQuery) async throws(GitHub.Failure)
        }
    }
}

extension GitHubContracts8.Agents.Repos.AutomationTags: HTTP.Interface {}

extension GitHubContracts8.Agents.Repos.AutomationTags.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "agents/repos"
        \.owner
        \.repo
        "automation-tags"
        HTTP.Query.form(GitHubContracts8.Agents.Repos.AutomationTags.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, GitHubContracts8.Agents.Repos.AutomationTags.Reply.ListHeaders>,
                HTTP.Reply.JSON<GitHubContracts8.Agents.Repos.AutomationTags.Reply.List.Codec>
            >,
            GitHub.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(GitHubContracts8.Agents.Repos.AutomationTags.Reply.ListHeaders.self), HTTP.Reply.JSON(GitHubContracts8.Agents.Repos.AutomationTags.Reply.List.coder)),
            or: GitHub.Failure.refusal
        )
    }
}

extension GitHubContracts8.Agents.Repos.AutomationTags.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "agents/repos"
        \.owner
        \.repo
        "automation-tags"
        HTTP.Body.json(GitHubContracts8.Agents.Repos.AutomationTags.Request.Create.self)
    }
}

extension GitHubContracts8.Agents.Repos.AutomationTags.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "agents/repos"
        \.owner
        \.repo
        "automation-tags"
        \.tagId
    }
}

extension GitHubContracts8.Agents.Repos.AutomationTags.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "agents/repos"
        \.owner
        \.repo
        "automation-tags"
        \.tagId
        HTTP.Body.json(GitHubContracts8.Agents.Repos.AutomationTags.Request.Update.self)
    }
}

extension GitHubContracts8.Agents.Repos.AutomationTags.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "agents/repos"
        \.owner
        \.repo
        "automation-tags"
        \.tagId
        HTTP.Query.form(GitHubContracts8.Agents.Repos.AutomationTags.Request.DeleteQuery.self)
    }
}

extension GitHubContracts8.Agents.Repos.AutomationTags {
    public enum Request {}
}

extension GitHubContracts8.Agents.Repos.AutomationTags.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        public var perPage: Int64?

        public init(page: Int64? = nil, perPage: Int64? = nil) {
            self.page = page
            self.perPage = perPage
        }
    }
}

extension GitHubContracts8.Agents.Repos.AutomationTags.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: Swift.String
        public var idempotencyKey: Swift.String
        public var description: Swift.String?

        public init(name: Swift.String, idempotencyKey: Swift.String, description: Swift.String? = nil) {
            self.name = name
            self.idempotencyKey = idempotencyKey
            self.description = description
        }
    }
}

extension GitHubContracts8.Agents.Repos.AutomationTags.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var expectedTagVersion: Swift.String
        public var name: Swift.String?
        public var description: Swift.String?

        public init(expectedTagVersion: Swift.String, name: Swift.String? = nil, description: Swift.String? = nil) {
            self.expectedTagVersion = expectedTagVersion
            self.name = name
            self.description = description
        }
    }
}

extension GitHubContracts8.Agents.Repos.AutomationTags.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var expectedTagVersion: Swift.String

        public init(expectedTagVersion: Swift.String) {
            self.expectedTagVersion = expectedTagVersion
        }
    }
}

extension GitHubContracts8.Agents.Repos.AutomationTags {
    public enum Reply {}
}

extension GitHubContracts8.Agents.Repos.AutomationTags.Reply {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}

extension GitHubContracts8.Agents.Repos.AutomationTags.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var tags: [GitHubContracts8.Agents.Repos.AutomationTags.Reply.List.Tags]
        public var totalCount: Int32

        public init(tags: [GitHubContracts8.Agents.Repos.AutomationTags.Reply.List.Tags], totalCount: Int32) {
            self.tags = tags
            self.totalCount = totalCount
        }
    }
}

extension GitHubContracts8.Agents.Repos.AutomationTags.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var id: Swift.String
        public var name: Swift.String
        public var description: Swift.String
        public var version: Swift.String
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(
            id: Swift.String,
            name: Swift.String,
            description: Swift.String,
            version: Swift.String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        ) {
            self.id = id
            self.name = name
            self.description = description
            self.version = version
            self.createdAt = createdAt
            self.updatedAt = updatedAt
        }
    }
}

extension GitHubContracts8.Agents.Repos.AutomationTags.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var id: Swift.String
        public var name: Swift.String
        public var description: Swift.String
        public var version: Swift.String
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(
            id: Swift.String,
            name: Swift.String,
            description: Swift.String,
            version: Swift.String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        ) {
            self.id = id
            self.name = name
            self.description = description
            self.version = version
            self.createdAt = createdAt
            self.updatedAt = updatedAt
        }
    }
}

extension GitHubContracts8.Agents.Repos.AutomationTags.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var id: Swift.String
        public var name: Swift.String
        public var description: Swift.String
        public var version: Swift.String
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(
            id: Swift.String,
            name: Swift.String,
            description: Swift.String,
            version: Swift.String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        ) {
            self.id = id
            self.name = name
            self.description = description
            self.version = version
            self.createdAt = createdAt
            self.updatedAt = updatedAt
        }
    }
}

extension GitHubContracts8.Agents.Repos.AutomationTags.Reply.ListHeaders {
    public static var names: [Swift.String] { ["Link"] }
    public static var lists: [Swift.String] { [] }
    public static var prefixes: [Swift.String] { [] }

    public init(values: Values, prefixed: [Swift.String: [Swift.String: Swift.String]]) {
        self.init(link: values.link)
    }

    public var values: Values { .init(link: link) }

    public var prefixed: [Swift.String: [Swift.String: Swift.String]] { [:] }
}

extension GitHubContracts8.Agents.Repos.AutomationTags.Reply.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Link")
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}

extension GitHubContracts8.Agents.Repos.AutomationTags.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Tags: Hashable, Sendable, JSON.Coded {
        public var id: Swift.String
        public var name: Swift.String
        public var description: Swift.String
        public var version: Swift.String
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(
            id: Swift.String,
            name: Swift.String,
            description: Swift.String,
            version: Swift.String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        ) {
            self.id = id
            self.name = name
            self.description = description
            self.version = version
            self.createdAt = createdAt
            self.updatedAt = updatedAt
        }
    }
}
