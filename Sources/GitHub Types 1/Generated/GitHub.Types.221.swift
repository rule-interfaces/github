public import Coder
public import Email
import Email_JSON
public import GitHub
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NullableSimpleCommit: Hashable, Sendable, JSON.Coded {
        public var id: Swift.String
        public var treeId: Swift.String
        public var message: Swift.String
        public var timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var author: GitHub.NullableSimpleCommit.Author?
        public var committer: GitHub.NullableSimpleCommit.Committer?

        public init(
            id: Swift.String,
            treeId: Swift.String,
            message: Swift.String,
            timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            author: GitHub.NullableSimpleCommit.Author? = nil,
            committer: GitHub.NullableSimpleCommit.Committer? = nil
        ) {
            self.id = id
            self.treeId = treeId
            self.message = message
            self.timestamp = timestamp
            self.author = author
            self.committer = committer
        }
    }
}

extension GitHub.NullableSimpleCommit {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Author: Hashable, Sendable, JSON.Coded {
        public var name: Swift.String
        public var email: Coder::Coder.Text<Email::Email.Address>

        public init(name: Swift.String, email: Coder::Coder.Text<Email::Email.Address>) {
            self.name = name
            self.email = email
        }
    }
}

extension GitHub.NullableSimpleCommit {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Committer: Hashable, Sendable, JSON.Coded {
        public var name: Swift.String
        public var email: Coder::Coder.Text<Email::Email.Address>

        public init(name: Swift.String, email: Coder::Coder.Text<Email::Email.Address>) {
            self.name = name
            self.email = email
        }
    }
}
