public import Coder
public import GitHub
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GitTree: Hashable, Sendable, JSON.Coded {
        public var sha: Swift.String
        public var truncated: Bool
        public var tree: [GitHub.GitTree.Tree]
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(sha: Swift.String, truncated: Bool, tree: [GitHub.GitTree.Tree], url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil) {
            self.sha = sha
            self.truncated = truncated
            self.tree = tree
            self.url = url
        }
    }
}

extension GitHub.GitTree {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Tree: Hashable, Sendable, JSON.Coded {
        public var path: Swift.String
        public var mode: Swift.String
        public var type: Swift.String
        public var sha: Swift.String
        public var size: Int64?
        public var url: Swift.String?

        public init(path: Swift.String, mode: Swift.String, type: Swift.String, sha: Swift.String, size: Int64? = nil, url: Swift.String? = nil) {
            self.path = path
            self.mode = mode
            self.type = type
            self.sha = sha
            self.size = size
            self.url = url
        }
    }
}
