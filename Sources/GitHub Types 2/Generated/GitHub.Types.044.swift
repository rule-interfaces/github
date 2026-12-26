public import Coder
public import GitHub
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RulesetVersion: Hashable, Sendable, JSON.Coded {
        public var versionId: Int64
        public var actor: GitHub.RulesetVersion.Actor
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(versionId: Int64, actor: GitHub.RulesetVersion.Actor, updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>) {
            self.versionId = versionId
            self.actor = actor
            self.updatedAt = updatedAt
        }
    }
}

extension GitHub.RulesetVersion {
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
