public import Coder
public import GitHub
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Tag: Hashable, Sendable, JSON.Coded {
        public var name: Swift.String
        public var commit: GitHub.Tag.Commit
        public var zipballUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var tarballUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var nodeId: Swift.String

        public init(name: Swift.String, commit: GitHub.Tag.Commit, zipballUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>, tarballUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>, nodeId: Swift.String) {
            self.name = name
            self.commit = commit
            self.zipballUrl = zipballUrl
            self.tarballUrl = tarballUrl
            self.nodeId = nodeId
        }
    }
}

extension GitHub.Tag {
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
