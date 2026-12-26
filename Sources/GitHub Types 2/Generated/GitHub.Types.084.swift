public import Coder
public import GitHub
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GitTag: Hashable, Sendable, JSON.Coded {
        public var nodeId: Swift.String
        public var tag: Swift.String
        public var sha: Swift.String
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var message: Swift.String
        public var tagger: GitHub.GitTag.Tagger
        public var object: GitHub.GitTag.Object
        public var verification: GitHub.Verification?

        public init(
            nodeId: Swift.String,
            tag: Swift.String,
            sha: Swift.String,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            message: Swift.String,
            tagger: GitHub.GitTag.Tagger,
            object: GitHub.GitTag.Object,
            verification: GitHub.Verification? = nil
        ) {
            self.nodeId = nodeId
            self.tag = tag
            self.sha = sha
            self.url = url
            self.message = message
            self.tagger = tagger
            self.object = object
            self.verification = verification
        }
    }
}

extension GitHub.GitTag {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Tagger: Hashable, Sendable, JSON.Coded {
        public var date: Swift.String
        public var email: Swift.String
        public var name: Swift.String

        public init(date: Swift.String, email: Swift.String, name: Swift.String) {
            self.date = date
            self.email = email
            self.name = name
        }
    }
}

extension GitHub.GitTag {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var sha: Swift.String
        public var type: Swift.String
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>

        public init(sha: Swift.String, type: Swift.String, url: Coder::Coder.Text<IETF.RFC.`3986`.URI>) {
            self.sha = sha
            self.type = type
            self.url = url
        }
    }
}
