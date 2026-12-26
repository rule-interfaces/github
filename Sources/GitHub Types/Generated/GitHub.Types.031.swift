public import Coder
import Coder_Macros
public import GitHub
public import GitHub_Types_2
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BranchWithProtection: Hashable, Sendable, JSON.Coded {
        public var name: Swift.String
        public var commit: GitHub.Commit
        @Named("_links")
        public var links: GitHub.BranchWithProtection.Links
        public var protected: Bool
        public var protection: GitHub.BranchProtection
        public var protectionUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var pattern: Swift.String?
        public var requiredApprovingReviewCount: Int64?

        public init(
            name: Swift.String,
            commit: GitHub.Commit,
            links: GitHub.BranchWithProtection.Links,
            protected: Bool,
            protection: GitHub.BranchProtection,
            protectionUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            pattern: Swift.String? = nil,
            requiredApprovingReviewCount: Int64? = nil
        ) {
            self.name = name
            self.commit = commit
            self.links = links
            self.protected = protected
            self.protection = protection
            self.protectionUrl = protectionUrl
            self.pattern = pattern
            self.requiredApprovingReviewCount = requiredApprovingReviewCount
        }
    }
}

extension GitHub.BranchWithProtection {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var html: Swift.String
        public var `self`: Coder::Coder.Text<IETF.RFC.`3986`.URI>

        public init(html: Swift.String, self _self: Coder::Coder.Text<IETF.RFC.`3986`.URI>) {
            self.html = html
            self.`self` = _self
        }
    }
}
