public import Coder
import Coder_Macros
public import GitHub
public import GitHub_Types_1
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LicenseContent: Hashable, Sendable, JSON.Coded {
        public var name: Swift.String
        public var path: Swift.String
        public var sha: Swift.String
        public var size: Int64
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var type: Swift.String
        public var content: Swift.String
        public var encoding: Swift.String
        @Named("_links")
        public var links: GitHub.LicenseContent.Links
        public var htmlUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var gitUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var downloadUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var license: GitHub.NullableLicenseSimple?

        public init(
            name: Swift.String,
            path: Swift.String,
            sha: Swift.String,
            size: Int64,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            type: Swift.String,
            content: Swift.String,
            encoding: Swift.String,
            links: GitHub.LicenseContent.Links,
            htmlUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            gitUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            downloadUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            license: GitHub.NullableLicenseSimple? = nil
        ) {
            self.name = name
            self.path = path
            self.sha = sha
            self.size = size
            self.url = url
            self.type = type
            self.content = content
            self.encoding = encoding
            self.links = links
            self.htmlUrl = htmlUrl
            self.gitUrl = gitUrl
            self.downloadUrl = downloadUrl
            self.license = license
        }
    }
}

extension GitHub.LicenseContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var `self`: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var git: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var html: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(self _self: Coder::Coder.Text<IETF.RFC.`3986`.URI>, git: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil, html: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil) {
            self.`self` = _self
            self.git = git
            self.html = html
        }
    }
}
