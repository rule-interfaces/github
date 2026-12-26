public import Form
public import Form_Macros
public import GitHub
public import GitHub_Types
public import GitHub_Types_1
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension GitHubContracts7.Repos.Pulls {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Artifacts: Artifacts.Interface, Sendable {
        public protocol Interface {
            func list(
                owner: Swift.String,
                repo: Swift.String,
                pullNumber: Int64,
                _ query: GitHubContracts7.Repos.Pulls.Artifacts.Request.ListQuery
            ) async throws(GitHub.Failure) -> [GitHub.PullRequestArtifact]
            func get(
                owner: Swift.String,
                repo: Swift.String,
                pullNumber: Int64,
                identifier: Swift.String,
                _ query: GitHubContracts7.Repos.Pulls.Artifacts.Request.GetQuery
            ) async throws(GitHub.Failure) -> GitHubContracts7.Repos.Pulls.Artifacts.Reply.Get
            func replace(
                owner: Swift.String,
                repo: Swift.String,
                pullNumber: Int64,
                identifier: Swift.String,
                _ request: GitHubContracts7.Repos.Pulls.Artifacts.Request.Replace
            ) async throws(GitHub.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, GitHub.PullRequestArtifact>
            func update(
                owner: Swift.String,
                repo: Swift.String,
                pullNumber: Int64,
                identifier: Swift.String,
                _ request: GitHubContracts7.Repos.Pulls.Artifacts.Request.Update
            ) async throws(GitHub.Failure) -> GitHub.PullRequestArtifact
            func delete(owner: Swift.String, repo: Swift.String, pullNumber: Int64, identifier: Swift.String) async throws(GitHub.Failure)
        }
    }
}

extension GitHubContracts7.Repos.Pulls.Artifacts: HTTP.Interface {}

extension GitHubContracts7.Repos.Pulls.Artifacts.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("repos/{}/{}/pulls/comments/{}")
        "repos"
        \.owner
        \.repo
        "pulls"
        \.pullNumber
        "artifacts"
        HTTP.Query.form(GitHubContracts7.Repos.Pulls.Artifacts.Request.ListQuery.self)
    }
}

extension GitHubContracts7.Repos.Pulls.Artifacts.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("repos/{}/{}/pulls/comments/{}/reactions")
        "repos"
        \.owner
        \.repo
        "pulls"
        \.pullNumber
        "artifacts"
        \.identifier
        HTTP.Query.form(GitHubContracts7.Repos.Pulls.Artifacts.Request.GetQuery.self)
    }
}

extension GitHubContracts7.Repos.Pulls.Artifacts.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "repos"
        \.owner
        \.repo
        "pulls"
        \.pullNumber
        "artifacts"
        \.identifier
        HTTP.Body.json(GitHubContracts7.Repos.Pulls.Artifacts.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<GitHub.PullRequestArtifact.Codec>>, GitHub.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(GitHub.PullRequestArtifact.coder)), or: GitHub.Failure.refusal)
    }
}

extension GitHubContracts7.Repos.Pulls.Artifacts.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "repos"
        \.owner
        \.repo
        "pulls"
        \.pullNumber
        "artifacts"
        \.identifier
        HTTP.Body.json(GitHubContracts7.Repos.Pulls.Artifacts.Request.Update.self)
    }
}

extension GitHubContracts7.Repos.Pulls.Artifacts.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "repos"
        \.owner
        \.repo
        "pulls"
        \.pullNumber
        "artifacts"
        \.identifier
    }
}

extension GitHubContracts7.Repos.Pulls.Artifacts {
    public enum Request {}
}

extension GitHubContracts7.Repos.Pulls.Artifacts.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var commitOid: Swift.String?
        public var page: Int64?
        public var perPage: Int64?

        public init(commitOid: Swift.String? = nil, page: Int64? = nil, perPage: Int64? = nil) {
            self.commitOid = commitOid
            self.page = page
            self.perPage = perPage
        }
    }
}

extension GitHubContracts7.Repos.Pulls.Artifacts.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        public var perPage: Int64?

        public init(page: Int64? = nil, perPage: Int64? = nil) {
            self.page = page
            self.perPage = perPage
        }
    }
}

extension GitHubContracts7.Repos.Pulls.Artifacts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var body: Swift.String
        public var type: GitHubContracts7.Repos.Pulls.Artifacts.Request.Replace.TypeValue?
        public var commitOid: Swift.String?

        public init(body: Swift.String, type: GitHubContracts7.Repos.Pulls.Artifacts.Request.Replace.TypeValue? = nil, commitOid: Swift.String? = nil) {
            self.body = body
            self.type = type
            self.commitOid = commitOid
        }
    }
}

extension GitHubContracts7.Repos.Pulls.Artifacts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var body: Swift.String?
        public var commitOid: Swift.String?

        public init(body: Swift.String? = nil, commitOid: Swift.String? = nil) {
            self.body = body
            self.commitOid = commitOid
        }
    }
}

extension GitHubContracts7.Repos.Pulls.Artifacts {
    public enum Reply {}
}

extension GitHubContracts7.Repos.Pulls.Artifacts.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var artifact: GitHub.PullRequestArtifact
        public var versions: [GitHub.PullRequestArtifactVersion]
        public var hasNextPage: Bool

        public init(artifact: GitHub.PullRequestArtifact, versions: [GitHub.PullRequestArtifactVersion], hasNextPage: Bool) {
            self.artifact = artifact
            self.versions = versions
            self.hasNextPage = hasNextPage
        }
    }
}

extension GitHubContracts7.Repos.Pulls.Artifacts.Request.Replace.TypeValue {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "generic": .generic
            case "embedded_html": .embeddedHtml
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .generic: "generic"
        case .embeddedHtml: "embedded_html"
        case .other(let value): value
        }
    }
}

extension GitHubContracts7.Repos.Pulls.Artifacts.Request.Replace {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case generic
        case embeddedHtml
        case other(Swift.String)
    }
}
