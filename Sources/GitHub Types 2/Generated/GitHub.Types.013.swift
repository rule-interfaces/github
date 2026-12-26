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
    public struct GistCommit: Hashable, Sendable, JSON.Coded {
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var version: Swift.String
        public var changeStatus: GitHub.GistCommit.ChangeStatus
        public var committedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var user: GitHub.NullableSimpleUser?

        public init(
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            version: Swift.String,
            changeStatus: GitHub.GistCommit.ChangeStatus,
            committedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            user: GitHub.NullableSimpleUser? = nil
        ) {
            self.url = url
            self.version = version
            self.changeStatus = changeStatus
            self.committedAt = committedAt
            self.user = user
        }
    }
}

extension GitHub.GistCommit {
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
