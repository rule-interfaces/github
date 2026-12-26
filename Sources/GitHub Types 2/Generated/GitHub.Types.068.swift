public import Coder
public import GitHub
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StatusCheckPolicy: Hashable, Sendable, JSON.Coded {
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var strict: Bool
        public var contexts: [Swift.String]
        public var checks: [GitHub.StatusCheckPolicy.Checks]
        public var contextsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>

        public init(
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            strict: Bool,
            contexts: [Swift.String],
            checks: [GitHub.StatusCheckPolicy.Checks],
            contextsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        ) {
            self.url = url
            self.strict = strict
            self.contexts = contexts
            self.checks = checks
            self.contextsUrl = contextsUrl
        }
    }
}

extension GitHub.StatusCheckPolicy {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Checks: Hashable, Sendable, JSON.Coded {
        public var context: Swift.String
        public var appId: Int64?

        public init(context: Swift.String, appId: Int64? = nil) {
            self.context = context
            self.appId = appId
        }
    }
}
