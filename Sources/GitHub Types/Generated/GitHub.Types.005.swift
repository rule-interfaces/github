public import Coder
public import GitHub
public import GitHub_Types_1
public import GitHub_Types_2
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Event: Hashable, Sendable, JSON.Coded {
        public var id: Swift.String
        public var actor: GitHub.Actor
        public var repo: GitHub.Event.Repo
        public var payload: GitHub.Event.Payload
        public var `public`: Bool
        public var type: Swift.String?
        public var org: GitHub.Actor?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            id: Swift.String,
            actor: GitHub.Actor,
            repo: GitHub.Event.Repo,
            payload: GitHub.Event.Payload,
            public: Bool,
            type: Swift.String? = nil,
            org: GitHub.Actor? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.id = id
            self.actor = actor
            self.repo = repo
            self.payload = payload
            self.`public` = `public`
            self.type = type
            self.org = org
            self.createdAt = createdAt
        }
    }
}

extension GitHub.Event.Payload {
    public static var coder: GitHub.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && GitHub.has(json, ["ref", "ref_type", "full_ref", "master_branch", "pusher_type"]) { return .createEvent(try GitHub.CreateEvent.coder.parse(json: json)) }
                if json.isObject && GitHub.has(json, ["repository_id", "push_id", "ref", "head", "before"]) { return .pushEvent(try GitHub.PushEvent.coder.parse(json: json)) }
                if json.isObject && GitHub.has(json, ["ref", "ref_type", "full_ref", "pusher_type"]) { return .deleteEvent(try GitHub.DeleteEvent.coder.parse(json: json)) }
                if json.isObject && GitHub.has(json, ["action", "issue", "comment"]) { return .issueCommentEvent(try GitHub.IssueCommentEvent.coder.parse(json: json)) }
                if json.isObject && GitHub.has(json, ["action", "number", "pull_request"]) { return .pullRequestEvent(try GitHub.PullRequestEvent.coder.parse(json: json)) }
                if json.isObject && GitHub.has(json, ["action", "comment", "pull_request"]) { return .pullRequestReviewCommentEvent(try GitHub.PullRequestReviewCommentEvent.coder.parse(json: json)) }
                if json.isObject && GitHub.has(json, ["action", "review", "pull_request"]) { return .pullRequestReviewEvent(try GitHub.PullRequestReviewEvent.coder.parse(json: json)) }
                if json.isObject && GitHub.has(json, ["action", "discussion"]) { return .discussionEvent(try GitHub.DiscussionEvent.coder.parse(json: json)) }
                if json.isObject && GitHub.has(json, ["action", "issue"]) { return .issuesEvent(try GitHub.IssuesEvent.coder.parse(json: json)) }
                if json.isObject && GitHub.has(json, ["action", "forkee"]) { return .forkEvent(try GitHub.ForkEvent.coder.parse(json: json)) }
                if json.isObject && GitHub.has(json, ["action", "member"]) { return .memberEvent(try GitHub.MemberEvent.coder.parse(json: json)) }
                if json.isObject && GitHub.has(json, ["action", "comment"]) { return .commitCommentEvent(try GitHub.CommitCommentEvent.coder.parse(json: json)) }
                if json.isObject && GitHub.has(json, ["action", "release"]) { return .releaseEvent(try GitHub.ReleaseEvent.coder.parse(json: json)) }
                if json.isObject && GitHub.has(json, ["pages"]) { return .gollumEvent(try GitHub.GollumEvent.coder.parse(json: json)) }
                if json.isObject && GitHub.has(json, ["action"]) { return .watchEvent(try GitHub.WatchEvent.coder.parse(json: json)) }
                if json.isObject { return .publicEvent(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .createEvent(let value): try GitHub.CreateEvent.coder.json(value)
                case .deleteEvent(let value): try GitHub.DeleteEvent.coder.json(value)
                case .discussionEvent(let value): try GitHub.DiscussionEvent.coder.json(value)
                case .issuesEvent(let value): try GitHub.IssuesEvent.coder.json(value)
                case .issueCommentEvent(let value): try GitHub.IssueCommentEvent.coder.json(value)
                case .forkEvent(let value): try GitHub.ForkEvent.coder.json(value)
                case .gollumEvent(let value): try GitHub.GollumEvent.coder.json(value)
                case .memberEvent(let value): try GitHub.MemberEvent.coder.json(value)
                case .publicEvent(let value): try JSON.coder.json(value)
                case .pushEvent(let value): try GitHub.PushEvent.coder.json(value)
                case .pullRequestEvent(let value): try GitHub.PullRequestEvent.coder.json(value)
                case .pullRequestReviewCommentEvent(let value): try GitHub.PullRequestReviewCommentEvent.coder.json(value)
                case .pullRequestReviewEvent(let value): try GitHub.PullRequestReviewEvent.coder.json(value)
                case .commitCommentEvent(let value): try GitHub.CommitCommentEvent.coder.json(value)
                case .releaseEvent(let value): try GitHub.ReleaseEvent.coder.json(value)
                case .watchEvent(let value): try GitHub.WatchEvent.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension GitHub.Event {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Repo: Hashable, Sendable, JSON.Coded {
        public var id: Int64
        public var name: Swift.String
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>

        public init(id: Int64, name: Swift.String, url: Coder::Coder.Text<IETF.RFC.`3986`.URI>) {
            self.id = id
            self.name = name
            self.url = url
        }
    }
}

extension GitHub.Event {
    public enum Payload: Hashable, Sendable, JSON.Coded {
        indirect case createEvent(GitHub.CreateEvent)
        indirect case deleteEvent(GitHub.DeleteEvent)
        indirect case discussionEvent(GitHub.DiscussionEvent)
        indirect case issuesEvent(GitHub.IssuesEvent)
        indirect case issueCommentEvent(GitHub.IssueCommentEvent)
        indirect case forkEvent(GitHub.ForkEvent)
        indirect case gollumEvent(GitHub.GollumEvent)
        indirect case memberEvent(GitHub.MemberEvent)
        indirect case publicEvent(JSON)
        indirect case pushEvent(GitHub.PushEvent)
        indirect case pullRequestEvent(GitHub.PullRequestEvent)
        indirect case pullRequestReviewCommentEvent(GitHub.PullRequestReviewCommentEvent)
        indirect case pullRequestReviewEvent(GitHub.PullRequestReviewEvent)
        indirect case commitCommentEvent(GitHub.CommitCommentEvent)
        indirect case releaseEvent(GitHub.ReleaseEvent)
        indirect case watchEvent(GitHub.WatchEvent)
        case other(JSON)
    }
}
