public import Coder
public import GitHub
public import GitHub_Types_1
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GistHistory: Hashable, Sendable, JSON.Coded {
        public var user: GitHub.NullableSimpleUser?
        public var version: Swift.String?
        public var committedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var changeStatus: GitHub.GistHistory.ChangeStatus?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(
            user: GitHub.NullableSimpleUser? = nil,
            version: Swift.String? = nil,
            committedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            changeStatus: GitHub.GistHistory.ChangeStatus? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
        ) {
            self.user = user
            self.version = version
            self.committedAt = committedAt
            self.changeStatus = changeStatus
            self.url = url
        }
    }
}

extension GitHub.GistHistory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChangeStatus: Hashable, Sendable, JSON.Coded {
        public var total: Int64?
        public var additions: Int64?
        public var deletions: Int64?

        public init(total: Int64? = nil, additions: Int64? = nil, deletions: Int64? = nil) {
            self.total = total
            self.additions = additions
            self.deletions = deletions
        }
    }
}
