public import Coder
public import GitHub
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ShortBranch: Hashable, Sendable, JSON.Coded {
        public var name: Swift.String
        public var commit: GitHub.ShortBranch.Commit
        public var protected: Bool?
        public var protection: GitHub.BranchProtection?
        public var protectionUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(
            name: Swift.String,
            commit: GitHub.ShortBranch.Commit,
            protected: Bool? = nil,
            protection: GitHub.BranchProtection? = nil,
            protectionUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
        ) {
            self.name = name
            self.commit = commit
            self.protected = protected
            self.protection = protection
            self.protectionUrl = protectionUrl
        }
    }
}

extension GitHub.ShortBranch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Commit: Hashable, Sendable, JSON.Coded {
        public var sha: Swift.String
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>

        public init(sha: Swift.String, url: Coder::Coder.Text<IETF.RFC.`3986`.URI>) {
            self.sha = sha
            self.url = url
        }
    }
}
