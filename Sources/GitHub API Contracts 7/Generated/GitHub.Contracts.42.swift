public import Coder
public import Form
import Form_IETF_RFC_3339
import Form_IETF_RFC_3986
public import Form_Macros
public import GitHub
public import GitHub_Types
public import GitHub_Types_1
public import GitHub_Types_2
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_3339
public import IETF_RFC_3986
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension GitHubContracts7.Repos {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Stacks: Stacks.Interface, Sendable {
        public protocol Interface {
            func list(owner: Swift.String, repo: Swift.String, _ query: GitHubContracts7.Repos.Stacks.Request.ListQuery) async throws(GitHub.Failure) -> [GitHub.PullRequestStackMinimal]
            func create(owner: Swift.String, repo: Swift.String, _ request: GitHubContracts7.Repos.Stacks.Request.Create) async throws(GitHub.Failure) -> GitHubContracts7.Repos.Stacks.Reply.Create
            func get(owner: Swift.String, repo: Swift.String, stackNumber: Int64) async throws(GitHub.Failure) -> GitHubContracts7.Repos.Stacks.Reply.Get
            func add(
                owner: Swift.String,
                repo: Swift.String,
                stackNumber: Int64,
                _ request: GitHubContracts7.Repos.Stacks.Request.Add
            ) async throws(GitHub.Failure) -> GitHubContracts7.Repos.Stacks.Reply.Add
            func unstack(
                owner: Swift.String,
                repo: Swift.String,
                stackNumber: Int64
            ) async throws(GitHub.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, GitHubContracts7.Repos.Stacks.Reply.Unstack?>
        }
    }
}

extension GitHubContracts7.Repos.Stacks: HTTP.Interface {}

extension GitHubContracts7.Repos.Stacks.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "repos"
        \.owner
        \.repo
        "stacks"
        HTTP.Query.form(GitHubContracts7.Repos.Stacks.Request.ListQuery.self)
    }
}

extension GitHubContracts7.Repos.Stacks.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "repos"
        \.owner
        \.repo
        "stacks"
        HTTP.Body.json(GitHubContracts7.Repos.Stacks.Request.Create.self)
    }
}

extension GitHubContracts7.Repos.Stacks.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "repos"
        \.owner
        \.repo
        "stacks"
        \.stackNumber
    }
}

extension GitHubContracts7.Repos.Stacks.Add: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "repos"
        \.owner
        \.repo
        "stacks"
        \.stackNumber
        "add"
        HTTP.Body.json(GitHubContracts7.Repos.Stacks.Request.Add.self)
    }
}

extension GitHubContracts7.Repos.Stacks.Unstack: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "repos"
        \.owner
        \.repo
        "stacks"
        \.stackNumber
        "unstack"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.Optional<HTTP.Reply.JSON<GitHubContracts7.Repos.Stacks.Reply.Unstack.Codec>>>, GitHub.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.Optional(HTTP.Reply.JSON(GitHubContracts7.Repos.Stacks.Reply.Unstack.coder))), or: GitHub.Failure.refusal)
    }
}

extension GitHubContracts7.Repos.Stacks {
    public enum Request {}
}

extension GitHubContracts7.Repos.Stacks.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var pullRequest: Int64?
        public var perPage: Int64?
        public var page: Int64?

        public init(pullRequest: Int64? = nil, perPage: Int64? = nil, page: Int64? = nil) {
            self.pullRequest = pullRequest
            self.perPage = perPage
            self.page = page
        }
    }
}

extension GitHubContracts7.Repos.Stacks.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var pullRequests: [Int64]

        public init(pullRequests: [Int64]) {
            self.pullRequests = pullRequests
        }
    }
}

extension GitHubContracts7.Repos.Stacks.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Add: Hashable, Sendable, JSON.Coded {
        public var pullRequests: [Int64]

        public init(pullRequests: [Int64]) {
            self.pullRequests = pullRequests
        }
    }
}

extension GitHubContracts7.Repos.Stacks {
    public enum Reply {}
}

extension GitHubContracts7.Repos.Stacks.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var id: Int64
        public var number: Int64
        public var nodeId: Swift.String
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var base: GitHubContracts7.Repos.Stacks.Reply.Create.Base
        public var open: Bool
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var pullRequests: [GitHub.PullRequestStackPullRequest]

        public init(
            id: Int64,
            number: Int64,
            nodeId: Swift.String,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            base: GitHubContracts7.Repos.Stacks.Reply.Create.Base,
            open: Bool,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            pullRequests: [GitHub.PullRequestStackPullRequest]
        ) {
            self.id = id
            self.number = number
            self.nodeId = nodeId
            self.url = url
            self.base = base
            self.open = open
            self.createdAt = createdAt
            self.pullRequests = pullRequests
        }
    }
}

extension GitHubContracts7.Repos.Stacks.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var id: Int64
        public var number: Int64
        public var nodeId: Swift.String
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var base: GitHubContracts7.Repos.Stacks.Reply.Get.Base
        public var open: Bool
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var pullRequests: [GitHub.PullRequestStackPullRequest]

        public init(
            id: Int64,
            number: Int64,
            nodeId: Swift.String,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            base: GitHubContracts7.Repos.Stacks.Reply.Get.Base,
            open: Bool,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            pullRequests: [GitHub.PullRequestStackPullRequest]
        ) {
            self.id = id
            self.number = number
            self.nodeId = nodeId
            self.url = url
            self.base = base
            self.open = open
            self.createdAt = createdAt
            self.pullRequests = pullRequests
        }
    }
}

extension GitHubContracts7.Repos.Stacks.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Add: Hashable, Sendable, JSON.Coded {
        public var id: Int64
        public var number: Int64
        public var nodeId: Swift.String
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var base: GitHubContracts7.Repos.Stacks.Reply.Add.Base
        public var open: Bool
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var pullRequests: [GitHub.PullRequestStackPullRequest]

        public init(
            id: Int64,
            number: Int64,
            nodeId: Swift.String,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            base: GitHubContracts7.Repos.Stacks.Reply.Add.Base,
            open: Bool,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            pullRequests: [GitHub.PullRequestStackPullRequest]
        ) {
            self.id = id
            self.number = number
            self.nodeId = nodeId
            self.url = url
            self.base = base
            self.open = open
            self.createdAt = createdAt
            self.pullRequests = pullRequests
        }
    }
}

extension GitHubContracts7.Repos.Stacks.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Unstack: Hashable, Sendable, JSON.Coded {
        public var id: Int64
        public var number: Int64
        public var nodeId: Swift.String
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var base: GitHubContracts7.Repos.Stacks.Reply.Unstack.Base
        public var open: Bool
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var pullRequests: [GitHub.PullRequestStackPullRequest]

        public init(
            id: Int64,
            number: Int64,
            nodeId: Swift.String,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            base: GitHubContracts7.Repos.Stacks.Reply.Unstack.Base,
            open: Bool,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            pullRequests: [GitHub.PullRequestStackPullRequest]
        ) {
            self.id = id
            self.number = number
            self.nodeId = nodeId
            self.url = url
            self.base = base
            self.open = open
            self.createdAt = createdAt
            self.pullRequests = pullRequests
        }
    }
}

extension GitHubContracts7.Repos.Stacks.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Base: Hashable, Sendable, JSON.Coded {
        public var ref: Swift.String

        public init(ref: Swift.String) {
            self.ref = ref
        }
    }
}

extension GitHubContracts7.Repos.Stacks.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Base: Hashable, Sendable, JSON.Coded {
        public var ref: Swift.String

        public init(ref: Swift.String) {
            self.ref = ref
        }
    }
}

extension GitHubContracts7.Repos.Stacks.Reply.Add {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Base: Hashable, Sendable, JSON.Coded {
        public var ref: Swift.String

        public init(ref: Swift.String) {
            self.ref = ref
        }
    }
}

extension GitHubContracts7.Repos.Stacks.Reply.Unstack {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Base: Hashable, Sendable, JSON.Coded {
        public var ref: Swift.String

        public init(ref: Swift.String) {
            self.ref = ref
        }
    }
}
