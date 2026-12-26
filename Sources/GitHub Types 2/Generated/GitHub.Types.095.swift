public import Coder
public import GitHub
public import GitHub_Types_1
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReleaseAsset: Hashable, Sendable, JSON.Coded {
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var browserDownloadUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var id: Int64
        public var nodeId: Swift.String
        public var name: Swift.String
        public var state: GitHub.ReleaseAsset.State
        public var contentType: Swift.String
        public var size: Int64
        public var downloadCount: Int64
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var label: Swift.String?
        public var digest: Swift.String?
        public var uploader: GitHub.NullableSimpleUser?

        public init(
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            browserDownloadUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            id: Int64,
            nodeId: Swift.String,
            name: Swift.String,
            state: GitHub.ReleaseAsset.State,
            contentType: Swift.String,
            size: Int64,
            downloadCount: Int64,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            label: Swift.String? = nil,
            digest: Swift.String? = nil,
            uploader: GitHub.NullableSimpleUser? = nil
        ) {
            self.url = url
            self.browserDownloadUrl = browserDownloadUrl
            self.id = id
            self.nodeId = nodeId
            self.name = name
            self.state = state
            self.contentType = contentType
            self.size = size
            self.downloadCount = downloadCount
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.label = label
            self.digest = digest
            self.uploader = uploader
        }
    }
}

extension GitHub.ReleaseAsset.State {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "uploaded": .uploaded
            case "open": .open
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .uploaded: "uploaded"
        case .open: "open"
        case .other(let value): value
        }
    }
}

extension GitHub.ReleaseAsset {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case uploaded
        case open
        case other(Swift.String)
    }
}
