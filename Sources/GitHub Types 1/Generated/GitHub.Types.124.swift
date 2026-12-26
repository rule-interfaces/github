public import Coder
public import GitHub
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GitRef: Hashable, Sendable, JSON.Coded {
        public var ref: Swift.String
        public var nodeId: Swift.String
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var object: GitHub.GitRef.Object

        public init(ref: Swift.String, nodeId: Swift.String, url: Coder::Coder.Text<IETF.RFC.`3986`.URI>, object: GitHub.GitRef.Object) {
            self.ref = ref
            self.nodeId = nodeId
            self.url = url
            self.object = object
        }
    }
}

extension GitHub.GitRef {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var type: Swift.String
        public var sha: Swift.String
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>

        public init(type: Swift.String, sha: Swift.String, url: Coder::Coder.Text<IETF.RFC.`3986`.URI>) {
            self.type = type
            self.sha = sha
            self.url = url
        }
    }
}
