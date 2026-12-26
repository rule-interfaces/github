public import Coder
public import GitHub
public import GitHub_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Activity: Hashable, Sendable, JSON.Coded {
        public var id: Int64
        public var nodeId: Swift.String
        public var before: Swift.String
        public var after: Swift.String
        public var ref: Swift.String
        public var timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var activityType: GitHub.Activity.ActivityType
        public var actor: GitHub.NullableSimpleUser?

        public init(
            id: Int64,
            nodeId: Swift.String,
            before: Swift.String,
            after: Swift.String,
            ref: Swift.String,
            timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            activityType: GitHub.Activity.ActivityType,
            actor: GitHub.NullableSimpleUser? = nil
        ) {
            self.id = id
            self.nodeId = nodeId
            self.before = before
            self.after = after
            self.ref = ref
            self.timestamp = timestamp
            self.activityType = activityType
            self.actor = actor
        }
    }
}

extension GitHub.Activity.ActivityType {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "push": .push
            case "force_push": .forcePush
            case "branch_deletion": .branchDeletion
            case "branch_creation": .branchCreation
            case "pr_merge": .prMerge
            case "merge_queue_merge": .mergeQueueMerge
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .push: "push"
        case .forcePush: "force_push"
        case .branchDeletion: "branch_deletion"
        case .branchCreation: "branch_creation"
        case .prMerge: "pr_merge"
        case .mergeQueueMerge: "merge_queue_merge"
        case .other(let value): value
        }
    }
}

extension GitHub.Activity {
    public enum ActivityType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case push
        case forcePush
        case branchDeletion
        case branchCreation
        case prMerge
        case mergeQueueMerge
        case other(Swift.String)
    }
}
