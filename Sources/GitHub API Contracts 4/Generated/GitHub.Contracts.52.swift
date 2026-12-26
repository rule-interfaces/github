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

extension GitHubContracts4.Repos {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Activity: Activity.Interface, Sendable {
        public protocol Interface {
            func list(
                owner: Swift.String,
                repo: Swift.String,
                _ query: GitHubContracts4.Repos.Activity.Request.ListQuery
            ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts4.Repos.Activity.Reply.ListHeaders, [GitHub.Activity]>
        }
    }
}

extension GitHubContracts4.Repos.Activity: HTTP.Interface {}

extension GitHubContracts4.Repos.Activity.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "repos"
        \.owner
        \.repo
        "activity"
        HTTP.Query.form(GitHubContracts4.Repos.Activity.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, GitHubContracts4.Repos.Activity.Reply.ListHeaders>, HTTP.Reply.JSON<[GitHub.Activity].Codec>>, GitHub.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(GitHubContracts4.Repos.Activity.Reply.ListHeaders.self), HTTP.Reply.JSON([GitHub.Activity].coder)), or: GitHub.Failure.refusal)
    }
}

extension GitHubContracts4.Repos.Activity {
    public enum Request {}
}

extension GitHubContracts4.Repos.Activity.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var direction: GitHubContracts4.Repos.Activity.Request.ListQuery.Direction?
        public var perPage: Int64?
        public var before: Swift.String?
        public var after: Swift.String?
        public var ref: Swift.String?
        public var actor: Swift.String?
        public var timePeriod: GitHubContracts4.Repos.Activity.Request.ListQuery.TimePeriod?
        public var activityType: GitHubContracts4.Repos.Activity.Request.ListQuery.ActivityType?

        public init(
            direction: GitHubContracts4.Repos.Activity.Request.ListQuery.Direction? = nil,
            perPage: Int64? = nil,
            before: Swift.String? = nil,
            after: Swift.String? = nil,
            ref: Swift.String? = nil,
            actor: Swift.String? = nil,
            timePeriod: GitHubContracts4.Repos.Activity.Request.ListQuery.TimePeriod? = nil,
            activityType: GitHubContracts4.Repos.Activity.Request.ListQuery.ActivityType? = nil
        ) {
            self.direction = direction
            self.perPage = perPage
            self.before = before
            self.after = after
            self.ref = ref
            self.actor = actor
            self.timePeriod = timePeriod
            self.activityType = activityType
        }
    }
}

extension GitHubContracts4.Repos.Activity {
    public enum Reply {}
}

extension GitHubContracts4.Repos.Activity.Reply {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}

extension GitHubContracts4.Repos.Activity.Request.ListQuery.Direction {
    public var description: Swift.String { rawValue }
}

extension GitHubContracts4.Repos.Activity.Request.ListQuery.TimePeriod {
    public var description: Swift.String { rawValue }
}

extension GitHubContracts4.Repos.Activity.Request.ListQuery.ActivityType {
    public var description: Swift.String { rawValue }
}

extension GitHubContracts4.Repos.Activity.Request.ListQuery {
    public enum Direction: Swift.String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension GitHubContracts4.Repos.Activity.Request.ListQuery {
    public enum TimePeriod: Swift.String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case day
        case week
        case month
        case quarter
        case year
    }
}

extension GitHubContracts4.Repos.Activity.Request.ListQuery {
    public enum ActivityType: Swift.String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case push
        case forcePush = "force_push"
        case branchCreation = "branch_creation"
        case branchDeletion = "branch_deletion"
        case prMerge = "pr_merge"
        case mergeQueueMerge = "merge_queue_merge"
    }
}

extension GitHubContracts4.Repos.Activity.Reply.ListHeaders {
    public static var names: [Swift.String] { ["Link"] }
    public static var lists: [Swift.String] { [] }
    public static var prefixes: [Swift.String] { [] }

    public init(values: Values, prefixed: [Swift.String: [Swift.String: Swift.String]]) {
        self.init(link: values.link)
    }

    public var values: Values { .init(link: link) }

    public var prefixed: [Swift.String: [Swift.String: Swift.String]] { [:] }
}

extension GitHubContracts4.Repos.Activity.Reply.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Link")
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}
