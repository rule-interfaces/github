public import Coder
public import GitHub
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CodeScanningSarifsReceipt: Hashable, Sendable, JSON.Coded {
        public var id: Swift.String?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(id: Swift.String? = nil, url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil) {
            self.id = id
            self.url = url
        }
    }
}
