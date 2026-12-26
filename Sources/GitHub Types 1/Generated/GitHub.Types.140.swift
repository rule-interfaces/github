public import Coder
public import GitHub
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PageDeployment: Hashable, Sendable, JSON.Coded {
        public var id: GitHub.PageDeployment.Id
        public var statusUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var pageUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var previewUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(
            id: GitHub.PageDeployment.Id,
            statusUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            pageUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            previewUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
        ) {
            self.id = id
            self.statusUrl = statusUrl
            self.pageUrl = pageUrl
            self.previewUrl = previewUrl
        }
    }
}

extension GitHub.PageDeployment.Id {
    public static var coder: GitHub.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isNumber { return .integer(try Int64.coder.parse(json: json)) }
                if json.isString { return .text(try Swift.String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .integer(let value): try Int64.coder.json(value)
                case .text(let value): try Swift.String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension GitHub.PageDeployment {
    public enum Id: Hashable, Sendable, JSON.Coded {
        indirect case integer(Int64)
        indirect case text(Swift.String)
        case other(JSON)
    }
}
