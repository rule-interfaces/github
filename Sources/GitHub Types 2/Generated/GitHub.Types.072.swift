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
    public struct CodeScanningCodeqlDatabase: Hashable, Sendable, JSON.Coded {
        public var id: Int64
        public var name: Swift.String
        public var language: Swift.String
        public var uploader: GitHub.SimpleUser
        public var contentType: Swift.String
        public var size: Int64
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var commitOid: Swift.String?

        public init(
            id: Int64,
            name: Swift.String,
            language: Swift.String,
            uploader: GitHub.SimpleUser,
            contentType: Swift.String,
            size: Int64,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            commitOid: Swift.String? = nil
        ) {
            self.id = id
            self.name = name
            self.language = language
            self.uploader = uploader
            self.contentType = contentType
            self.size = size
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.url = url
            self.commitOid = commitOid
        }
    }
}
