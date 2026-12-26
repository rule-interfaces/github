public import Coder
public import GitHub
public import GitHub_Types_1
public import GitHub_Types_2
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReleaseEvent: Hashable, Sendable, JSON.Coded {
        public var action: Swift.String
        public var release: GitHub.ReleaseEvent.Release

        public init(action: Swift.String, release: GitHub.ReleaseEvent.Release) {
            self.action = action
            self.release = release
        }
    }
}

extension GitHub.ReleaseEvent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Release: Hashable, Sendable, JSON.Coded {
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var htmlUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var assetsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var uploadUrl: Swift.String
        public var id: Int64
        public var nodeId: Swift.String
        public var tagName: Swift.String
        public var targetCommitish: Swift.String
        public var draft: Bool
        public var prerelease: Bool
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var author: GitHub.SimpleUser
        public var assets: [GitHub.ReleaseAsset]
        public var tarballUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var zipballUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var name: Swift.String?
        public var body: Swift.String?
        public var immutable: Bool?
        public var publishedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var bodyHtml: Swift.String?
        public var bodyText: Swift.String?
        public var mentionsCount: Int64?
        public var discussionUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var reactions: GitHub.ReactionRollup?
        public var isShortDescriptionHtmlTruncated: Bool?
        public var shortDescriptionHtml: Swift.String?

        public init(
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            htmlUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            assetsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            uploadUrl: Swift.String,
            id: Int64,
            nodeId: Swift.String,
            tagName: Swift.String,
            targetCommitish: Swift.String,
            draft: Bool,
            prerelease: Bool,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            author: GitHub.SimpleUser,
            assets: [GitHub.ReleaseAsset],
            tarballUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            zipballUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            name: Swift.String? = nil,
            body: Swift.String? = nil,
            immutable: Bool? = nil,
            publishedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            bodyHtml: Swift.String? = nil,
            bodyText: Swift.String? = nil,
            mentionsCount: Int64? = nil,
            discussionUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            reactions: GitHub.ReactionRollup? = nil,
            isShortDescriptionHtmlTruncated: Bool? = nil,
            shortDescriptionHtml: Swift.String? = nil
        ) {
            self.url = url
            self.htmlUrl = htmlUrl
            self.assetsUrl = assetsUrl
            self.uploadUrl = uploadUrl
            self.id = id
            self.nodeId = nodeId
            self.tagName = tagName
            self.targetCommitish = targetCommitish
            self.draft = draft
            self.prerelease = prerelease
            self.createdAt = createdAt
            self.author = author
            self.assets = assets
            self.tarballUrl = tarballUrl
            self.zipballUrl = zipballUrl
            self.name = name
            self.body = body
            self.immutable = immutable
            self.publishedAt = publishedAt
            self.updatedAt = updatedAt
            self.bodyHtml = bodyHtml
            self.bodyText = bodyText
            self.mentionsCount = mentionsCount
            self.discussionUrl = discussionUrl
            self.reactions = reactions
            self.isShortDescriptionHtmlTruncated = isShortDescriptionHtmlTruncated
            self.shortDescriptionHtml = shortDescriptionHtml
        }
    }
}
