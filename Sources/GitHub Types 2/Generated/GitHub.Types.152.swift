public import Coder
public import GitHub
public import GitHub_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NullablePinnedIssueComment: Hashable, Sendable, JSON.Coded {
        public var pinnedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var pinnedBy: GitHub.NullableSimpleUser?

        public init(pinnedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, pinnedBy: GitHub.NullableSimpleUser? = nil) {
            self.pinnedAt = pinnedAt
            self.pinnedBy = pinnedBy
        }
    }
}
