public import Coder
public import GitHub
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CheckAutomatedSecurityFixes: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        public var paused: Bool

        public init(enabled: Bool, paused: Bool) {
            self.enabled = enabled
            self.paused = paused
        }
    }
}

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProtectedBranchAdminEnforced: Hashable, Sendable, JSON.Coded {
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var enabled: Bool

        public init(url: Coder::Coder.Text<IETF.RFC.`3986`.URI>, enabled: Bool) {
            self.url = url
            self.enabled = enabled
        }
    }
}
