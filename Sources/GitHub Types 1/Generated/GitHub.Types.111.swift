public import Coder
import Coder_Macros
public import GitHub
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContentSubmodule: Hashable, Sendable, JSON.Coded {
        public let type: GitHub.ContentSubmodule.TypeValue
        public var submoduleGitUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var size: Int64
        public var name: Swift.String
        public var path: Swift.String
        public var sha: Swift.String
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        @Named("_links")
        public var links: GitHub.ContentSubmodule.Links
        public var gitUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var htmlUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var downloadUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(
            submoduleGitUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            size: Int64,
            name: Swift.String,
            path: Swift.String,
            sha: Swift.String,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            links: GitHub.ContentSubmodule.Links,
            gitUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            htmlUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            downloadUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
        ) {
            self.submoduleGitUrl = submoduleGitUrl
            self.size = size
            self.name = name
            self.path = path
            self.sha = sha
            self.url = url
            self.links = links
            self.gitUrl = gitUrl
            self.htmlUrl = htmlUrl
            self.downloadUrl = downloadUrl
            self.type = .submodule
        }

        private init(
            type: GitHub.ContentSubmodule.TypeValue,
            submoduleGitUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            size: Int64,
            name: Swift.String,
            path: Swift.String,
            sha: Swift.String,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            links: GitHub.ContentSubmodule.Links,
            gitUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?,
            htmlUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?,
            downloadUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        ) {
            self.type = type
            self.submoduleGitUrl = submoduleGitUrl
            self.size = size
            self.name = name
            self.path = path
            self.sha = sha
            self.url = url
            self.links = links
            self.gitUrl = gitUrl
            self.htmlUrl = htmlUrl
            self.downloadUrl = downloadUrl
        }
    }
}

extension GitHub.ContentSubmodule.TypeValue {
    public var description: Swift.String { rawValue }
}

extension GitHub.ContentSubmodule {
    public enum TypeValue: Swift.String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case submodule
    }
}

extension GitHub.ContentSubmodule {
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
