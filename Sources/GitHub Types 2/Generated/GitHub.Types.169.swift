public import Coder
public import GitHub
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecretScanningLocationPullRequestComment: Hashable, Sendable, JSON.Coded {
        public var pullRequestCommentUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var htmlUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(pullRequestCommentUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>, htmlUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil) {
            self.pullRequestCommentUrl = pullRequestCommentUrl
            self.htmlUrl = htmlUrl
        }
    }
}
