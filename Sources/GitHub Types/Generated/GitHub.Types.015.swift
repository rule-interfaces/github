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
    public struct Migration: Hashable, Sendable, JSON.Coded {
        public var id: Int64
        public var guid: Swift.String
        public var state: Swift.String
        public var lockRepositories: Bool
        public var excludeMetadata: Bool
        public var excludeGitData: Bool
        public var excludeAttachments: Bool
        public var excludeReleases: Bool
        public var excludeOwnerProjects: Bool
        public var orgMetadataOnly: Bool
        public var repositories: [GitHub.Repository]
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var nodeId: Swift.String
        public var owner: GitHub.NullableSimpleUser?
        public var archiveUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var exclude: [Swift.String]?

        public init(
            id: Int64,
            guid: Swift.String,
            state: Swift.String,
            lockRepositories: Bool,
            excludeMetadata: Bool,
            excludeGitData: Bool,
            excludeAttachments: Bool,
            excludeReleases: Bool,
            excludeOwnerProjects: Bool,
            orgMetadataOnly: Bool,
            repositories: [GitHub.Repository],
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            nodeId: Swift.String,
            owner: GitHub.NullableSimpleUser? = nil,
            archiveUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            exclude: [Swift.String]? = nil
        ) {
            self.id = id
            self.guid = guid
            self.state = state
            self.lockRepositories = lockRepositories
            self.excludeMetadata = excludeMetadata
            self.excludeGitData = excludeGitData
            self.excludeAttachments = excludeAttachments
            self.excludeReleases = excludeReleases
            self.excludeOwnerProjects = excludeOwnerProjects
            self.orgMetadataOnly = orgMetadataOnly
            self.repositories = repositories
            self.url = url
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.nodeId = nodeId
            self.owner = owner
            self.archiveUrl = archiveUrl
            self.exclude = exclude
        }
    }
}
