public import Coder
public import GitHub
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecretScanningLocationDiscussionBody: Hashable, Sendable, JSON.Coded {
        public var discussionBodyUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>

        public init(discussionBodyUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>) {
            self.discussionBodyUrl = discussionBodyUrl
        }
    }
}
