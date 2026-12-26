public import Coder
public import GitHub
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConcurrencyGroupList: Hashable, Sendable, JSON.Coded {
        public var totalCount: Int64
        public var concurrencyGroups: [GitHub.ConcurrencyGroupList.ConcurrencyGroups]

        public init(totalCount: Int64, concurrencyGroups: [GitHub.ConcurrencyGroupList.ConcurrencyGroups]) {
            self.totalCount = totalCount
            self.concurrencyGroups = concurrencyGroups
        }
    }
}

extension GitHub.ConcurrencyGroupList {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConcurrencyGroups: Hashable, Sendable, JSON.Coded {
        public var groupName: Swift.String
        public var groupUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var lastAcquiredAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(groupName: Swift.String, groupUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>, lastAcquiredAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.groupName = groupName
            self.groupUrl = groupUrl
            self.lastAcquiredAt = lastAcquiredAt
        }
    }
}
