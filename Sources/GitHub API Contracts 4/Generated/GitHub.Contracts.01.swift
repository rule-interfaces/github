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
    public struct Artifacts: Artifacts.Interface, Sendable {
        public protocol Interface {
            func list(
                owner: Swift.String,
                repo: Swift.String,
                _ query: GitHubContracts4.Repos.Actions.Artifacts.Request.ListQuery
            ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts4.Repos.Actions.Artifacts.Reply.ListHeaders, GitHubContracts4.Repos.Actions.Artifacts.Reply.List>
            func get(owner: Swift.String, repo: Swift.String, artifactId: Int64) async throws(GitHub.Failure) -> GitHub.Artifact
            func delete(owner: Swift.String, repo: Swift.String, artifactId: Int64) async throws(GitHub.Failure)
            func get(
                owner: Swift.String,
                repo: Swift.String,
                artifactId: Int64,
                archiveFormat: Swift.String
            ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts4.Repos.Actions.Artifacts.Reply.GetOwnerRepoArtifactIdArchiveFormatHeaders, HTTP.Reply.Nothing>
        }
    }
}

extension GitHubContracts4.Repos.Actions.Artifacts: HTTP.Interface {}

extension GitHubContracts4.Repos.Actions.Artifacts.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "repos"
        \.owner
        \.repo
        "actions/artifacts"
        HTTP.Query.form(GitHubContracts4.Repos.Actions.Artifacts.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, GitHubContracts4.Repos.Actions.Artifacts.Reply.ListHeaders>,
                HTTP.Reply.JSON<GitHubContracts4.Repos.Actions.Artifacts.Reply.List.Codec>
            >,
            GitHub.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(GitHubContracts4.Repos.Actions.Artifacts.Reply.ListHeaders.self), HTTP.Reply.JSON(GitHubContracts4.Repos.Actions.Artifacts.Reply.List.coder)),
            or: GitHub.Failure.refusal
        )
    }
}

extension GitHubContracts4.Repos.Actions.Artifacts.GetOwnerRepoArtifactId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "repos"
        \.owner
        \.repo
        "actions/artifacts"
        \.artifactId
    }
}

extension GitHubContracts4.Repos.Actions.Artifacts.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "repos"
        \.owner
        \.repo
        "actions/artifacts"
        \.artifactId
    }
}

extension GitHubContracts4.Repos.Actions.Artifacts.GetOwnerRepoArtifactIdArchiveFormat: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "repos"
        \.owner
        \.repo
        "actions/artifacts"
        \.artifactId
        \.archiveFormat
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, GitHubContracts4.Repos.Actions.Artifacts.Reply.GetOwnerRepoArtifactIdArchiveFormatHeaders>, HTTP.Reply.Nothing>,
            GitHub.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(GitHubContracts4.Repos.Actions.Artifacts.Reply.GetOwnerRepoArtifactIdArchiveFormatHeaders.self), HTTP.Reply.Nothing(), redirects: true),
            or: GitHub.Failure.refusal
        )
    }
}

extension GitHubContracts4.Repos.Actions.Artifacts {
    public enum Request {}
}

extension GitHubContracts4.Repos.Actions.Artifacts.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var perPage: Int64?
        public var page: Int64?
        public var name: Swift.String?

        public init(perPage: Int64? = nil, page: Int64? = nil, name: Swift.String? = nil) {
            self.perPage = perPage
            self.page = page
            self.name = name
        }
    }
}

extension GitHubContracts4.Repos.Actions.Artifacts {
    public enum Reply {}
}

extension GitHubContracts4.Repos.Actions.Artifacts.Reply {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}

extension GitHubContracts4.Repos.Actions.Artifacts.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var totalCount: Int64
        public var artifacts: [GitHub.Artifact]

        public init(totalCount: Int64, artifacts: [GitHub.Artifact]) {
            self.totalCount = totalCount
            self.artifacts = artifacts
        }
    }
}

extension GitHubContracts4.Repos.Actions.Artifacts.Reply {
    public struct GetOwnerRepoArtifactIdArchiveFormatHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var location: Swift.String?

        public init(location: Swift.String? = nil) {
            self.location = location
        }
    }
}

extension GitHubContracts4.Repos.Actions.Artifacts.Reply.ListHeaders {
    public static var names: [Swift.String] { ["Link"] }
    public static var lists: [Swift.String] { [] }
    public static var prefixes: [Swift.String] { [] }

    public init(values: Values, prefixed: [Swift.String: [Swift.String: Swift.String]]) {
        self.init(link: values.link)
    }

    public var values: Values { .init(link: link) }

    public var prefixed: [Swift.String: [Swift.String: Swift.String]] { [:] }
}

extension GitHubContracts4.Repos.Actions.Artifacts.Reply.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Link")
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}

extension GitHubContracts4.Repos.Actions.Artifacts.Reply.GetOwnerRepoArtifactIdArchiveFormatHeaders {
    public static var names: [Swift.String] { ["Location"] }
    public static var lists: [Swift.String] { [] }
    public static var prefixes: [Swift.String] { [] }

    public init(values: Values, prefixed: [Swift.String: [Swift.String: Swift.String]]) {
        self.init(location: values.location)
    }

    public var values: Values { .init(location: location) }

    public var prefixed: [Swift.String: [Swift.String: Swift.String]] { [:] }
}

extension GitHubContracts4.Repos.Actions.Artifacts.Reply.GetOwnerRepoArtifactIdArchiveFormatHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Location")
        public var location: Swift.String?

        public init(location: Swift.String? = nil) {
            self.location = location
        }
    }
}
