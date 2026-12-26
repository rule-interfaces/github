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
    public struct TimelineCommittedEvent: Hashable, Sendable, JSON.Coded {
        public var sha: Swift.String
        public var nodeId: Swift.String
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var author: GitHub.TimelineCommittedEvent.Author
        public var committer: GitHub.TimelineCommittedEvent.Committer
        public var message: Swift.String
        public var tree: GitHub.TimelineCommittedEvent.Tree
        public var parents: [GitHub.TimelineCommittedEvent.Parents]
        public var verification: GitHub.TimelineCommittedEvent.Verification
        public var htmlUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var event: Swift.String?

        public init(
            sha: Swift.String,
            nodeId: Swift.String,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            author: GitHub.TimelineCommittedEvent.Author,
            committer: GitHub.TimelineCommittedEvent.Committer,
            message: Swift.String,
            tree: GitHub.TimelineCommittedEvent.Tree,
            parents: [GitHub.TimelineCommittedEvent.Parents],
            verification: GitHub.TimelineCommittedEvent.Verification,
            htmlUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            event: Swift.String? = nil
        ) {
            self.sha = sha
            self.nodeId = nodeId
            self.url = url
            self.author = author
            self.committer = committer
            self.message = message
            self.tree = tree
            self.parents = parents
            self.verification = verification
            self.htmlUrl = htmlUrl
            self.event = event
        }
    }
}

extension GitHub.TimelineCommittedEvent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Author: Hashable, Sendable, JSON.Coded {
        public var date: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var email: Swift.String
        public var name: Swift.String

        public init(date: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, email: Swift.String, name: Swift.String) {
            self.date = date
            self.email = email
            self.name = name
        }
    }
}

extension GitHub.TimelineCommittedEvent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Committer: Hashable, Sendable, JSON.Coded {
        public var date: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var email: Swift.String
        public var name: Swift.String

        public init(date: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, email: Swift.String, name: Swift.String) {
            self.date = date
            self.email = email
            self.name = name
        }
    }
}

extension GitHub.TimelineCommittedEvent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Tree: Hashable, Sendable, JSON.Coded {
        public var sha: Swift.String
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>

        public init(sha: Swift.String, url: Coder::Coder.Text<IETF.RFC.`3986`.URI>) {
            self.sha = sha
            self.url = url
        }
    }
}

extension GitHub.TimelineCommittedEvent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Parents: Hashable, Sendable, JSON.Coded {
        public var sha: Swift.String
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var htmlUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>

        public init(sha: Swift.String, url: Coder::Coder.Text<IETF.RFC.`3986`.URI>, htmlUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>) {
            self.sha = sha
            self.url = url
            self.htmlUrl = htmlUrl
        }
    }
}

extension GitHub.TimelineCommittedEvent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Verification: Hashable, Sendable, JSON.Coded {
        public var verified: Bool
        public var reason: Swift.String
        public var signature: Swift.String?
        public var payload: Swift.String?
        public var verifiedAt: Swift.String?

        public init(verified: Bool, reason: Swift.String, signature: Swift.String? = nil, payload: Swift.String? = nil, verifiedAt: Swift.String? = nil) {
            self.verified = verified
            self.reason = reason
            self.signature = signature
            self.payload = payload
            self.verifiedAt = verifiedAt
        }
    }
}
