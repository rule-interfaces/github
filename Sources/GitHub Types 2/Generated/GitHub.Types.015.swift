public import Coder
public import GitHub
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ThreadSubscription: Hashable, Sendable, JSON.Coded {
        public var subscribed: Bool
        public var ignored: Bool
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var reason: Swift.String?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var threadUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var repositoryUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(
            subscribed: Bool,
            ignored: Bool,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            reason: Swift.String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            threadUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            repositoryUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
        ) {
            self.subscribed = subscribed
            self.ignored = ignored
            self.url = url
            self.reason = reason
            self.createdAt = createdAt
            self.threadUrl = threadUrl
            self.repositoryUrl = repositoryUrl
        }
    }
}
