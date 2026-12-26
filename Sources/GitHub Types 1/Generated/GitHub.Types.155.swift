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
    public struct RepositorySubscription: Hashable, Sendable, JSON.Coded {
        public var subscribed: Bool
        public var ignored: Bool
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var repositoryUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var reason: Swift.String?

        public init(
            subscribed: Bool,
            ignored: Bool,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            repositoryUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            reason: Swift.String? = nil
        ) {
            self.subscribed = subscribed
            self.ignored = ignored
            self.createdAt = createdAt
            self.url = url
            self.repositoryUrl = repositoryUrl
            self.reason = reason
        }
    }
}
