public import Coder
public import GitHub
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PorterAuthor: Hashable, Sendable, JSON.Coded {
        public var id: Int64
        public var remoteId: Swift.String
        public var remoteName: Swift.String
        public var email: Swift.String
        public var name: Swift.String
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var importUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>

        public init(
            id: Int64,
            remoteId: Swift.String,
            remoteName: Swift.String,
            email: Swift.String,
            name: Swift.String,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            importUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        ) {
            self.id = id
            self.remoteId = remoteId
            self.remoteName = remoteName
            self.email = email
            self.name = name
            self.url = url
            self.importUrl = importUrl
        }
    }
}
