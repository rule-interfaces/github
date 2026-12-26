public import Coder
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import GitHub
public import GitHub_Types
public import GitHub_Types_1
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension GitHubContracts6.Repos.Issues {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Artifacts: Artifacts.Interface, Sendable {
        public protocol Interface {
            func list(
                owner: Swift.String,
                repo: Swift.String,
                issueNumber: Int64,
                _ query: GitHubContracts6.Repos.Issues.Artifacts.Request.ListQuery
            ) async throws(GitHub.Failure) -> [GitHub.IssueArtifact]
            func create(
                owner: Swift.String,
                repo: Swift.String,
                issueNumber: Int64,
                _ request: GitHubContracts6.Repos.Issues.Artifacts.Request.Create
            ) async throws(GitHub.Failure) -> GitHub.IssueArtifact
            func get(
                owner: Swift.String,
                repo: Swift.String,
                issueNumber: Int64,
                artifactNumber: Int64,
                _ query: GitHubContracts6.Repos.Issues.Artifacts.Request.GetQuery
            ) async throws(GitHub.Failure) -> GitHubContracts6.Repos.Issues.Artifacts.Reply.Get
            func update(
                owner: Swift.String,
                repo: Swift.String,
                issueNumber: Int64,
                artifactNumber: Int64,
                _ request: GitHubContracts6.Repos.Issues.Artifacts.Request.Update
            ) async throws(GitHub.Failure) -> GitHub.IssueArtifact
            func delete(owner: Swift.String, repo: Swift.String, issueNumber: Int64, artifactNumber: Int64) async throws(GitHub.Failure)
        }
    }
}

extension GitHubContracts6.Repos.Issues.Artifacts: HTTP.Interface {}

extension GitHubContracts6.Repos.Issues.Artifacts.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("repos/{}/{}/issues/comments/{}", "repos/{}/{}/issues/events/{}")
        "repos"
        \.owner
        \.repo
        "issues"
        \.issueNumber
        "artifacts"
        HTTP.Query.form(GitHubContracts6.Repos.Issues.Artifacts.Request.ListQuery.self)
    }
}

extension GitHubContracts6.Repos.Issues.Artifacts.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "repos"
        \.owner
        \.repo
        "issues"
        \.issueNumber
        "artifacts"
        HTTP.Body.json(GitHubContracts6.Repos.Issues.Artifacts.Request.Create.self)
    }
}

extension GitHubContracts6.Repos.Issues.Artifacts.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("repos/{}/{}/issues/comments/{}/reactions")
        "repos"
        \.owner
        \.repo
        "issues"
        \.issueNumber
        "artifacts"
        \.artifactNumber
        HTTP.Query.form(GitHubContracts6.Repos.Issues.Artifacts.Request.GetQuery.self)
    }
}

extension GitHubContracts6.Repos.Issues.Artifacts.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "repos"
        \.owner
        \.repo
        "issues"
        \.issueNumber
        "artifacts"
        \.artifactNumber
        HTTP.Body.json(GitHubContracts6.Repos.Issues.Artifacts.Request.Update.self)
    }
}

extension GitHubContracts6.Repos.Issues.Artifacts.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        HTTP.Segments.Except("repos/{}/{}/issues/comments/{}/pin")
        "repos"
        \.owner
        \.repo
        "issues"
        \.issueNumber
        "artifacts"
        \.artifactNumber
    }
}

extension GitHubContracts6.Repos.Issues.Artifacts {
    public enum Request {}
}

extension GitHubContracts6.Repos.Issues.Artifacts.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var type: GitHubContracts6.Repos.Issues.Artifacts.Request.ListQuery.TypeValue?
        public var perPage: Int64?
        public var page: Int64?

        public init(type: GitHubContracts6.Repos.Issues.Artifacts.Request.ListQuery.TypeValue? = nil, perPage: Int64? = nil, page: Int64? = nil) {
            self.type = type
            self.perPage = perPage
            self.page = page
        }
    }
}

extension GitHubContracts6.Repos.Issues.Artifacts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: Swift.String
        public var body: Swift.String
        public var type: GitHubContracts6.Repos.Issues.Artifacts.Request.Create.TypeValue?

        public init(name: Swift.String, body: Swift.String, type: GitHubContracts6.Repos.Issues.Artifacts.Request.Create.TypeValue? = nil) {
            self.name = name
            self.body = body
            self.type = type
        }
    }
}

extension GitHubContracts6.Repos.Issues.Artifacts.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var perPage: Int64?
        public var page: Int64?

        public init(perPage: Int64? = nil, page: Int64? = nil) {
            self.perPage = perPage
            self.page = page
        }
    }
}

extension GitHubContracts6.Repos.Issues.Artifacts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: Swift.String?
        public var body: Swift.String?

        public init(name: Swift.String? = nil, body: Swift.String? = nil) {
            self.name = name
            self.body = body
        }
    }
}

extension GitHubContracts6.Repos.Issues.Artifacts {
    public enum Reply {}
}

extension GitHubContracts6.Repos.Issues.Artifacts.Reply {
    public enum Get: Hashable, Sendable, JSON.Coded {
        indirect case issueArtifact(GitHub.IssueArtifact)
        indirect case artifact(GitHubContracts6.Repos.Issues.Artifacts.Reply.Get.Artifact)
        case other(JSON)
    }
}

extension GitHubContracts6.Repos.Issues.Artifacts.Request.ListQuery.TypeValue {
    public var description: Swift.String { rawValue }
}

extension GitHubContracts6.Repos.Issues.Artifacts.Request.ListQuery {
    public enum TypeValue: Swift.String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case generic
        case link
        case plan
        case embeddedHtml = "embedded_html"
    }
}

extension GitHubContracts6.Repos.Issues.Artifacts.Request.Create.TypeValue {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "generic": .generic
            case "link": .link
            case "plan": .plan
            case "embedded_html": .embeddedHtml
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .generic: "generic"
        case .link: "link"
        case .plan: "plan"
        case .embeddedHtml: "embedded_html"
        case .other(let value): value
        }
    }
}

extension GitHubContracts6.Repos.Issues.Artifacts.Request.Create {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case generic
        case link
        case plan
        case embeddedHtml
        case other(Swift.String)
    }
}

extension GitHubContracts6.Repos.Issues.Artifacts.Reply.Get.Artifact.Versions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Actor: Hashable, Sendable, JSON.Coded {
        public var login: Swift.String
        public var id: Int64

        public init(login: Swift.String, id: Int64) {
            self.login = login
            self.id = id
        }
    }
}

extension GitHubContracts6.Repos.Issues.Artifacts.Reply.Get.Artifact {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Versions: Hashable, Sendable, JSON.Coded {
        public var version: Int64
        public var name: Swift.String
        public var body: Swift.String
        public var bodyHtml: Swift.String?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var actor: GitHubContracts6.Repos.Issues.Artifacts.Reply.Get.Artifact.Versions.Actor?

        public init(
            version: Int64,
            name: Swift.String,
            body: Swift.String,
            bodyHtml: Swift.String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            actor: GitHubContracts6.Repos.Issues.Artifacts.Reply.Get.Artifact.Versions.Actor? = nil
        ) {
            self.version = version
            self.name = name
            self.body = body
            self.bodyHtml = bodyHtml
            self.createdAt = createdAt
            self.actor = actor
        }
    }
}

extension GitHubContracts6.Repos.Issues.Artifacts.Reply.Get {
    public static var coder: GitHub.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && GitHub.has(json, ["id", "number", "type", "name", "body", "description"]) { return .issueArtifact(try GitHub.IssueArtifact.coder.parse(json: json)) }
                if json.isObject && GitHub.has(json, ["artifact", "versions", "has_next_page", "total_count"]) {
                    return .artifact(try GitHubContracts6.Repos.Issues.Artifacts.Reply.Get.Artifact.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .issueArtifact(let value): try GitHub.IssueArtifact.coder.json(value)
                case .artifact(let value): try GitHubContracts6.Repos.Issues.Artifacts.Reply.Get.Artifact.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension GitHubContracts6.Repos.Issues.Artifacts.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Artifact: Hashable, Sendable, JSON.Coded {
        public var artifact: GitHub.IssueArtifact
        public var hasNextPage: Bool
        public var totalCount: Int64
        public var versions: [GitHubContracts6.Repos.Issues.Artifacts.Reply.Get.Artifact.Versions]

        public init(artifact: GitHub.IssueArtifact, hasNextPage: Bool, totalCount: Int64, versions: [GitHubContracts6.Repos.Issues.Artifacts.Reply.Get.Artifact.Versions]) {
            self.artifact = artifact
            self.hasNextPage = hasNextPage
            self.totalCount = totalCount
            self.versions = versions
        }
    }
}
