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
    public struct TopicSearchResultItem: Hashable, Sendable, JSON.Coded {
        public var name: Swift.String
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var featured: Bool
        public var curated: Bool
        public var score: Double
        public var displayName: Swift.String?
        public var shortDescription: Swift.String?
        public var description: Swift.String?
        public var createdBy: Swift.String?
        public var released: Swift.String?
        public var repositoryCount: Int64?
        public var logoUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var textMatches: [GitHub.TopicSearchResultItem.TextMatches]?
        public var related: [GitHub.TopicSearchResultItem.Related]?
        public var aliases: [GitHub.TopicSearchResultItem.Aliases]?

        public init(
            name: Swift.String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            featured: Bool,
            curated: Bool,
            score: Double,
            displayName: Swift.String? = nil,
            shortDescription: Swift.String? = nil,
            description: Swift.String? = nil,
            createdBy: Swift.String? = nil,
            released: Swift.String? = nil,
            repositoryCount: Int64? = nil,
            logoUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            textMatches: [GitHub.TopicSearchResultItem.TextMatches]? = nil,
            related: [GitHub.TopicSearchResultItem.Related]? = nil,
            aliases: [GitHub.TopicSearchResultItem.Aliases]? = nil
        ) {
            self.name = name
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.featured = featured
            self.curated = curated
            self.score = score
            self.displayName = displayName
            self.shortDescription = shortDescription
            self.description = description
            self.createdBy = createdBy
            self.released = released
            self.repositoryCount = repositoryCount
            self.logoUrl = logoUrl
            self.textMatches = textMatches
            self.related = related
            self.aliases = aliases
        }
    }
}

extension GitHub.TopicSearchResultItem.TextMatches {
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

extension GitHub.TopicSearchResultItem.Related {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TopicRelation: Hashable, Sendable, JSON.Coded {
        public var id: Int64?
        public var name: Swift.String?
        public var topicId: Int64?
        public var relationType: Swift.String?

        public init(id: Int64? = nil, name: Swift.String? = nil, topicId: Int64? = nil, relationType: Swift.String? = nil) {
            self.id = id
            self.name = name
            self.topicId = topicId
            self.relationType = relationType
        }
    }
}

extension GitHub.TopicSearchResultItem.Aliases {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TopicRelation: Hashable, Sendable, JSON.Coded {
        public var id: Int64?
        public var name: Swift.String?
        public var topicId: Int64?
        public var relationType: Swift.String?

        public init(id: Int64? = nil, name: Swift.String? = nil, topicId: Int64? = nil, relationType: Swift.String? = nil) {
            self.id = id
            self.name = name
            self.topicId = topicId
            self.relationType = relationType
        }
    }
}

extension GitHub.TopicSearchResultItem {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TextMatches: Hashable, Sendable, JSON.Coded {
        public var objectUrl: Swift.String?
        public var objectType: Swift.String?
        public var property: Swift.String?
        public var fragment: Swift.String?
        public var matches: [GitHub.TopicSearchResultItem.TextMatches.Matches]?

        public init(
            objectUrl: Swift.String? = nil,
            objectType: Swift.String? = nil,
            property: Swift.String? = nil,
            fragment: Swift.String? = nil,
            matches: [GitHub.TopicSearchResultItem.TextMatches.Matches]? = nil
        ) {
            self.objectUrl = objectUrl
            self.objectType = objectType
            self.property = property
            self.fragment = fragment
            self.matches = matches
        }
    }
}

extension GitHub.TopicSearchResultItem {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Related: Hashable, Sendable, JSON.Coded {
        public var topicRelation: GitHub.TopicSearchResultItem.Related.TopicRelation?

        public init(topicRelation: GitHub.TopicSearchResultItem.Related.TopicRelation? = nil) {
            self.topicRelation = topicRelation
        }
    }
}

extension GitHub.TopicSearchResultItem {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Aliases: Hashable, Sendable, JSON.Coded {
        public var topicRelation: GitHub.TopicSearchResultItem.Aliases.TopicRelation?

        public init(topicRelation: GitHub.TopicSearchResultItem.Aliases.TopicRelation? = nil) {
            self.topicRelation = topicRelation
        }
    }
}
