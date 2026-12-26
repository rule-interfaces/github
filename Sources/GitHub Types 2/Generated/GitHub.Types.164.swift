public import Coder
public import GitHub
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecretScanningLocationDiscussionTitle: Hashable, Sendable, JSON.Coded {
        public var discussionTitleUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>

        public init(discussionTitleUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>) {
            self.discussionTitleUrl = discussionTitleUrl
        }
    }
}
