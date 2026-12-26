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
    public struct CommitComment: Hashable, Sendable, JSON.Coded {
        public var htmlUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var id: Int64
        public var nodeId: Swift.String
        public var body: Swift.String
        public var commitId: Swift.String
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var authorAssociation: GitHub.CommitComment.AuthorAssociation
        public var path: Swift.String?
        public var position: Int64?
        public var line: Int64?
        public var user: GitHub.NullableSimpleUser?
        public var reactions: GitHub.ReactionRollup?

        public init(
            htmlUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            id: Int64,
            nodeId: Swift.String,
            body: Swift.String,
            commitId: Swift.String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            authorAssociation: GitHub.CommitComment.AuthorAssociation,
            path: Swift.String? = nil,
            position: Int64? = nil,
            line: Int64? = nil,
            user: GitHub.NullableSimpleUser? = nil,
            reactions: GitHub.ReactionRollup? = nil
        ) {
            self.htmlUrl = htmlUrl
            self.url = url
            self.id = id
            self.nodeId = nodeId
            self.body = body
            self.commitId = commitId
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.authorAssociation = authorAssociation
            self.path = path
            self.position = position
            self.line = line
            self.user = user
            self.reactions = reactions
        }
    }
}

extension GitHub.CommitComment.AuthorAssociation {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "COLLABORATOR": .collaborator
            case "CONTRIBUTOR": .contributor
            case "FIRST_TIMER": .firstTimer
            case "FIRST_TIME_CONTRIBUTOR": .firstTimeContributor
            case "MANNEQUIN": .mannequin
            case "MEMBER": .member
            case "NONE": .none
            case "OWNER": .owner
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .collaborator: "COLLABORATOR"
        case .contributor: "CONTRIBUTOR"
        case .firstTimer: "FIRST_TIMER"
        case .firstTimeContributor: "FIRST_TIME_CONTRIBUTOR"
        case .mannequin: "MANNEQUIN"
        case .member: "MEMBER"
        case .none: "NONE"
        case .owner: "OWNER"
        case .other(let value): value
        }
    }
}

extension GitHub.CommitComment {
    public enum AuthorAssociation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case collaborator
        case contributor
        case firstTimer
        case firstTimeContributor
        case mannequin
        case member
        case none
        case owner
        case other(Swift.String)
    }
}
