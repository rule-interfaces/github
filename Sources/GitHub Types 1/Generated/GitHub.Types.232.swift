public import Coder
public import GitHub
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NullableGitUser: Hashable, Sendable, JSON.Coded {
        public var name: Swift.String?
        public var email: Swift.String?
        public var date: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(name: Swift.String? = nil, email: Swift.String? = nil, date: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.name = name
            self.email = email
            self.date = date
        }
    }
}
