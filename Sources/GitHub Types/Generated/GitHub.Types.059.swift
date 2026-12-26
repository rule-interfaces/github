public import Coder
public import GitHub
public import GitHub_Types_2
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CodeSearchResultItem: Hashable, Sendable, JSON.Coded {
        public var name: Swift.String
        public var path: Swift.String
        public var sha: Swift.String
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var gitUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var htmlUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var repository: GitHub.MinimalRepository
        public var score: Double
        public var fileSize: Int64?
        public var language: Swift.String?
        public var lastModifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var lineNumbers: [Swift.String]?
        public var textMatches: [GitHub.CodeSearchResultItem.TextMatches]?

        public init(
            name: Swift.String,
            path: Swift.String,
            sha: Swift.String,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            gitUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            htmlUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            repository: GitHub.MinimalRepository,
            score: Double,
            fileSize: Int64? = nil,
            language: Swift.String? = nil,
            lastModifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            lineNumbers: [Swift.String]? = nil,
            textMatches: [GitHub.CodeSearchResultItem.TextMatches]? = nil
        ) {
            self.name = name
            self.path = path
            self.sha = sha
            self.url = url
            self.gitUrl = gitUrl
            self.htmlUrl = htmlUrl
            self.repository = repository
            self.score = score
            self.fileSize = fileSize
            self.language = language
            self.lastModifiedAt = lastModifiedAt
            self.lineNumbers = lineNumbers
            self.textMatches = textMatches
        }
    }
}

extension GitHub.CodeSearchResultItem.TextMatches {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Matches: Hashable, Sendable, JSON.Coded {
        public var text: Swift.String?
        public var indices: [Int64]?

        public init(text: Swift.String? = nil, indices: [Int64]? = nil) {
            self.text = text
            self.indices = indices
        }
    }
}

extension GitHub.CodeSearchResultItem {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TextMatches: Hashable, Sendable, JSON.Coded {
        public var objectUrl: Swift.String?
        public var objectType: Swift.String?
        public var property: Swift.String?
        public var fragment: Swift.String?
        public var matches: [GitHub.CodeSearchResultItem.TextMatches.Matches]?

        public init(
            objectUrl: Swift.String? = nil,
            objectType: Swift.String? = nil,
            property: Swift.String? = nil,
            fragment: Swift.String? = nil,
            matches: [GitHub.CodeSearchResultItem.TextMatches.Matches]? = nil
        ) {
            self.objectUrl = objectUrl
            self.objectType = objectType
            self.property = property
            self.fragment = fragment
            self.matches = matches
        }
    }
}
