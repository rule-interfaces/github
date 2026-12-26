public import Coder
public import GitHub
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecretScanningLocationDiscussionComment: Hashable, Sendable, JSON.Coded {
        public var discussionCommentUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>

        public init(discussionCommentUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>) {
            self.discussionCommentUrl = discussionCommentUrl
        }
    }
}
