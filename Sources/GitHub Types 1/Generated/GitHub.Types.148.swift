public import GitHub
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PullRequestMergeAsyncResult: Hashable, Sendable, JSON.Coded {
        public var status: GitHub.PullRequestMergeAsyncResult.Status
        public var details: GitHub.PullRequestMergeAsyncResult.Details

        public init(status: GitHub.PullRequestMergeAsyncResult.Status, details: GitHub.PullRequestMergeAsyncResult.Details) {
            self.status = status
            self.details = details
        }
    }
}

extension GitHub.PullRequestMergeAsyncResult.Status {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "pending": .pending
            case "merged": .merged
            case "enqueued": .enqueued
            case "failed": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .pending: "pending"
        case .merged: "merged"
        case .enqueued: "enqueued"
        case .failed: "failed"
        case .other(let value): value
        }
    }
}

extension GitHub.PullRequestMergeAsyncResult.Details.Uuid.MergeMethod {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "default": .`default`
            case "merge": .merge
            case "squash": .squash
            case "rebase": .rebase
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .`default`: "default"
        case .merge: "merge"
        case .squash: "squash"
        case .rebase: "rebase"
        case .other(let value): value
        }
    }
}

extension GitHub.PullRequestMergeAsyncResult.Details.Uuid.MergeAction {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "default": .`default`
            case "merge_queue": .mergeQueue
            case "direct_merge": .directMerge
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .`default`: "default"
        case .mergeQueue: "merge_queue"
        case .directMerge: "direct_merge"
        case .other(let value): value
        }
    }
}

extension GitHub.PullRequestMergeAsyncResult.Details.Uuid {
    public enum MergeMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `default`
        case merge
        case squash
        case rebase
        case other(Swift.String)
    }
}

extension GitHub.PullRequestMergeAsyncResult.Details.Uuid {
    public enum MergeAction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `default`
        case mergeQueue
        case directMerge
        case other(Swift.String)
    }
}

extension GitHub.PullRequestMergeAsyncResult.Details {
    public static var coder: GitHub.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && GitHub.has(json, ["message", "uuid", "merge_method", "merge_action", "expected_head_sha"]) {
                    return .uuid(try GitHub.PullRequestMergeAsyncResult.Details.Uuid.coder.parse(json: json))
                }
                if json.isObject && GitHub.has(json, ["message", "sha"]) { return .sha(try GitHub.PullRequestMergeAsyncResult.Details.Sha.coder.parse(json: json)) }
                if json.isObject && GitHub.has(json, ["message"]) {
                    do throws(JSON.Error) {
                        return .object(try GitHub.PullRequestMergeAsyncResult.Details.Object.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && GitHub.has(json, ["message"]) { return .object2(try GitHub.PullRequestMergeAsyncResult.Details.Object2.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .uuid(let value): try GitHub.PullRequestMergeAsyncResult.Details.Uuid.coder.json(value)
                case .object(let value): try GitHub.PullRequestMergeAsyncResult.Details.Object.coder.json(value)
                case .object2(let value): try GitHub.PullRequestMergeAsyncResult.Details.Object2.coder.json(value)
                case .sha(let value): try GitHub.PullRequestMergeAsyncResult.Details.Sha.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension GitHub.PullRequestMergeAsyncResult.Details {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Uuid: Hashable, Sendable, JSON.Coded {
        public var message: Swift.String
        public var uuid: Swift.String
        public var mergeMethod: GitHub.PullRequestMergeAsyncResult.Details.Uuid.MergeMethod
        public var mergeAction: GitHub.PullRequestMergeAsyncResult.Details.Uuid.MergeAction
        public var expectedHeadSha: Swift.String
        public var bypassRules: Bool?

        public init(
            message: Swift.String,
            uuid: Swift.String,
            mergeMethod: GitHub.PullRequestMergeAsyncResult.Details.Uuid.MergeMethod,
            mergeAction: GitHub.PullRequestMergeAsyncResult.Details.Uuid.MergeAction,
            expectedHeadSha: Swift.String,
            bypassRules: Bool? = nil
        ) {
            self.message = message
            self.uuid = uuid
            self.mergeMethod = mergeMethod
            self.mergeAction = mergeAction
            self.expectedHeadSha = expectedHeadSha
            self.bypassRules = bypassRules
        }
    }
}

extension GitHub.PullRequestMergeAsyncResult.Details {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var message: Swift.String

        public init(message: Swift.String) {
            self.message = message
        }
    }
}

extension GitHub.PullRequestMergeAsyncResult.Details {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object2: Hashable, Sendable, JSON.Coded {
        public var message: Swift.String

        public init(message: Swift.String) {
            self.message = message
        }
    }
}

extension GitHub.PullRequestMergeAsyncResult.Details {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Sha: Hashable, Sendable, JSON.Coded {
        public var message: Swift.String
        public var sha: Swift.String

        public init(message: Swift.String, sha: Swift.String) {
            self.message = message
            self.sha = sha
        }
    }
}

extension GitHub.PullRequestMergeAsyncResult {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case merged
        case enqueued
        case failed
        case other(Swift.String)
    }
}

extension GitHub.PullRequestMergeAsyncResult {
    public enum Details: Hashable, Sendable, JSON.Coded {
        indirect case uuid(GitHub.PullRequestMergeAsyncResult.Details.Uuid)
        indirect case object(GitHub.PullRequestMergeAsyncResult.Details.Object)
        indirect case object2(GitHub.PullRequestMergeAsyncResult.Details.Object2)
        indirect case sha(GitHub.PullRequestMergeAsyncResult.Details.Sha)
        case other(JSON)
    }
}
