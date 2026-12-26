public import Coder
public import GitHub
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Blob: Hashable, Sendable, JSON.Coded {
        public var content: Swift.String
        public var encoding: Swift.String
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var sha: Swift.String
        public var nodeId: Swift.String
        public var size: Int64?
        public var highlightedContent: Swift.String?

        public init(
            content: Swift.String,
            encoding: Swift.String,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            sha: Swift.String,
            nodeId: Swift.String,
            size: Int64? = nil,
            highlightedContent: Swift.String? = nil
        ) {
            self.content = content
            self.encoding = encoding
            self.url = url
            self.sha = sha
            self.nodeId = nodeId
            self.size = size
            self.highlightedContent = highlightedContent
        }
    }
}
