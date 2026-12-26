public import Coder
public import GitHub
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RulesetVersionWithState: Hashable, Sendable, JSON.Coded {
        public var versionId: Int64
        public var actor: GitHub.RulesetVersionWithState.Actor
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var state: JSON

        public init(versionId: Int64, actor: GitHub.RulesetVersionWithState.Actor, updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, state: JSON) {
            self.versionId = versionId
            self.actor = actor
            self.updatedAt = updatedAt
            self.state = state
        }
    }
}

extension GitHub.RulesetVersionWithState {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Actor: Hashable, Sendable, JSON.Coded {
        public var id: Int64?
        public var type: Swift.String?

        public init(id: Int64? = nil, type: Swift.String? = nil) {
            self.id = id
            self.type = type
        }
    }
}
