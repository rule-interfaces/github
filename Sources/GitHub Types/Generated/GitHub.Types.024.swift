public import Coder
public import GitHub
public import GitHub_Types_1
public import GitHub_Types_2
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PendingDeployment: Hashable, Sendable, JSON.Coded {
        public var environment: GitHub.PendingDeployment.Environment
        public var waitTimer: Int64
        public var currentUserCanApprove: Bool
        public var reviewers: [GitHub.PendingDeployment.Reviewers]
        public var waitTimerStartedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            environment: GitHub.PendingDeployment.Environment,
            waitTimer: Int64,
            currentUserCanApprove: Bool,
            reviewers: [GitHub.PendingDeployment.Reviewers],
            waitTimerStartedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.environment = environment
            self.waitTimer = waitTimer
            self.currentUserCanApprove = currentUserCanApprove
            self.reviewers = reviewers
            self.waitTimerStartedAt = waitTimerStartedAt
        }
    }
}

extension GitHub.PendingDeployment.Reviewers.TypeValue {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "User": .user
            case "Team": .team
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .user: "User"
        case .team: "Team"
        case .other(let value): value
        }
    }
}

extension GitHub.PendingDeployment.Reviewers.Reviewer {
    public static var coder: GitHub.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject
                    && GitHub.has(
                        json,
                        [
                            "avatar_url",
                            "events_url",
                            "followers_url",
                            "following_url",
                            "gists_url",
                            "html_url",
                            "id",
                            "node_id",
                            "login",
                            "organizations_url",
                            "received_events_url",
                            "repos_url",
                            "site_admin",
                            "starred_url",
                            "subscriptions_url",
                            "type",
                            "url",
                        ]
                    )
                {
                    return .simpleUser(try GitHub.SimpleUser.coder.parse(json: json))
                }
                if json.isObject && GitHub.has(json, ["id", "node_id", "url", "members_url", "name", "permission", "html_url", "repositories_url", "slug", "type"]) {
                    return .team(try GitHub.Team.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .simpleUser(let value): try GitHub.SimpleUser.coder.json(value)
                case .team(let value): try GitHub.Team.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension GitHub.PendingDeployment.Reviewers {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case user
        case team
        case other(Swift.String)
    }
}

extension GitHub.PendingDeployment.Reviewers {
    public enum Reviewer: Hashable, Sendable, JSON.Coded {
        indirect case simpleUser(GitHub.SimpleUser)
        indirect case team(GitHub.Team)
        case other(JSON)
    }
}

extension GitHub.PendingDeployment {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Environment: Hashable, Sendable, JSON.Coded {
        public var id: Int64?
        public var nodeId: Swift.String?
        public var name: Swift.String?
        public var url: Swift.String?
        public var htmlUrl: Swift.String?

        public init(id: Int64? = nil, nodeId: Swift.String? = nil, name: Swift.String? = nil, url: Swift.String? = nil, htmlUrl: Swift.String? = nil) {
            self.id = id
            self.nodeId = nodeId
            self.name = name
            self.url = url
            self.htmlUrl = htmlUrl
        }
    }
}

extension GitHub.PendingDeployment {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Reviewers: Hashable, Sendable, JSON.Coded {
        public var type: GitHub.PendingDeployment.Reviewers.TypeValue?
        public var reviewer: GitHub.PendingDeployment.Reviewers.Reviewer?

        public init(type: GitHub.PendingDeployment.Reviewers.TypeValue? = nil, reviewer: GitHub.PendingDeployment.Reviewers.Reviewer? = nil) {
            self.type = type
            self.reviewer = reviewer
        }
    }
}
