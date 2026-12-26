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
    public struct Environment: Hashable, Sendable, JSON.Coded {
        public var id: Int64
        public var nodeId: Swift.String
        public var name: Swift.String
        public var url: Swift.String
        public var htmlUrl: Swift.String
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var protectionRules: [GitHub.Environment.ProtectionRules]?
        public var deploymentBranchPolicy: GitHub.DeploymentBranchPolicySettings?

        public init(
            id: Int64,
            nodeId: Swift.String,
            name: Swift.String,
            url: Swift.String,
            htmlUrl: Swift.String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            protectionRules: [GitHub.Environment.ProtectionRules]? = nil,
            deploymentBranchPolicy: GitHub.DeploymentBranchPolicySettings? = nil
        ) {
            self.id = id
            self.nodeId = nodeId
            self.name = name
            self.url = url
            self.htmlUrl = htmlUrl
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.protectionRules = protectionRules
            self.deploymentBranchPolicy = deploymentBranchPolicy
        }
    }
}

extension GitHub.Environment.ProtectionRules.PreventSelfReview.Reviewers.TypeValue {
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

extension GitHub.Environment.ProtectionRules.PreventSelfReview.Reviewers.Reviewer {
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

extension GitHub.Environment.ProtectionRules.PreventSelfReview.Reviewers {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case user
        case team
        case other(Swift.String)
    }
}

extension GitHub.Environment.ProtectionRules.PreventSelfReview.Reviewers {
    public enum Reviewer: Hashable, Sendable, JSON.Coded {
        indirect case simpleUser(GitHub.SimpleUser)
        indirect case team(GitHub.Team)
        case other(JSON)
    }
}

extension GitHub.Environment.ProtectionRules.PreventSelfReview {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Reviewers: Hashable, Sendable, JSON.Coded {
        public var type: GitHub.Environment.ProtectionRules.PreventSelfReview.Reviewers.TypeValue?
        public var reviewer: GitHub.Environment.ProtectionRules.PreventSelfReview.Reviewers.Reviewer?

        public init(type: GitHub.Environment.ProtectionRules.PreventSelfReview.Reviewers.TypeValue? = nil, reviewer: GitHub.Environment.ProtectionRules.PreventSelfReview.Reviewers.Reviewer? = nil) {
            self.type = type
            self.reviewer = reviewer
        }
    }
}

extension GitHub.Environment.ProtectionRules {
    public static var coder: GitHub.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && GitHub.has(json, ["id", "node_id", "type"]) {
                    do throws(JSON.Error) {
                        return .waitTimer(try GitHub.Environment.ProtectionRules.WaitTimer.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && GitHub.has(json, ["id", "node_id", "type"]) {
                    do throws(JSON.Error) {
                        return .preventSelfReview(try GitHub.Environment.ProtectionRules.PreventSelfReview.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && GitHub.has(json, ["id", "node_id", "type"]) { return .object(try GitHub.Environment.ProtectionRules.Object.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .waitTimer(let value): try GitHub.Environment.ProtectionRules.WaitTimer.coder.json(value)
                case .preventSelfReview(let value): try GitHub.Environment.ProtectionRules.PreventSelfReview.coder.json(value)
                case .object(let value): try GitHub.Environment.ProtectionRules.Object.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension GitHub.Environment.ProtectionRules {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WaitTimer: Hashable, Sendable, JSON.Coded {
        public var id: Int64
        public var nodeId: Swift.String
        public var type: Swift.String
        public var waitTimer: Int64?

        public init(id: Int64, nodeId: Swift.String, type: Swift.String, waitTimer: Int64? = nil) {
            self.id = id
            self.nodeId = nodeId
            self.type = type
            self.waitTimer = waitTimer
        }
    }
}

extension GitHub.Environment.ProtectionRules {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PreventSelfReview: Hashable, Sendable, JSON.Coded {
        public var id: Int64
        public var nodeId: Swift.String
        public var type: Swift.String
        public var preventSelfReview: Bool?
        public var reviewers: [GitHub.Environment.ProtectionRules.PreventSelfReview.Reviewers]?

        public init(id: Int64, nodeId: Swift.String, type: Swift.String, preventSelfReview: Bool? = nil, reviewers: [GitHub.Environment.ProtectionRules.PreventSelfReview.Reviewers]? = nil) {
            self.id = id
            self.nodeId = nodeId
            self.type = type
            self.preventSelfReview = preventSelfReview
            self.reviewers = reviewers
        }
    }
}

extension GitHub.Environment.ProtectionRules {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var id: Int64
        public var nodeId: Swift.String
        public var type: Swift.String

        public init(id: Int64, nodeId: Swift.String, type: Swift.String) {
            self.id = id
            self.nodeId = nodeId
            self.type = type
        }
    }
}

extension GitHub.Environment {
    public enum ProtectionRules: Hashable, Sendable, JSON.Coded {
        indirect case waitTimer(GitHub.Environment.ProtectionRules.WaitTimer)
        indirect case preventSelfReview(GitHub.Environment.ProtectionRules.PreventSelfReview)
        indirect case object(GitHub.Environment.ProtectionRules.Object)
        case other(JSON)
    }
}
