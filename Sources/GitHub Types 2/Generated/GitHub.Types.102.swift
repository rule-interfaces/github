public import Coder
public import GitHub
public import GitHub_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Stargazer: Hashable, Sendable, JSON.Coded {
        public var starredAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var user: GitHub.NullableSimpleUser?

        public init(starredAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, user: GitHub.NullableSimpleUser? = nil) {
            self.starredAt = starredAt
            self.user = user
        }
    }
}
