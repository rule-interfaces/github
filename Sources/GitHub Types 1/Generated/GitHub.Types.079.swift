public import Coder
public import GitHub
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ActionsCacheList: Hashable, Sendable, JSON.Coded {
        public var totalCount: Int64
        public var actionsCaches: [GitHub.ActionsCacheList.ActionsCaches]

        public init(totalCount: Int64, actionsCaches: [GitHub.ActionsCacheList.ActionsCaches]) {
            self.totalCount = totalCount
            self.actionsCaches = actionsCaches
        }
    }
}

extension GitHub.ActionsCacheList {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ActionsCaches: Hashable, Sendable, JSON.Coded {
        public var id: Int64?
        public var ref: Swift.String?
        public var key: Swift.String?
        public var version: Swift.String?
        public var lastAccessedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var sizeInBytes: Int64?

        public init(
            id: Int64? = nil,
            ref: Swift.String? = nil,
            key: Swift.String? = nil,
            version: Swift.String? = nil,
            lastAccessedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            sizeInBytes: Int64? = nil
        ) {
            self.id = id
            self.ref = ref
            self.key = key
            self.version = version
            self.lastAccessedAt = lastAccessedAt
            self.createdAt = createdAt
            self.sizeInBytes = sizeInBytes
        }
    }
}
