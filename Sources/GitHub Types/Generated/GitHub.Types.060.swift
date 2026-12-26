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
    public struct CommitSearchResultItem: Hashable, Sendable, JSON.Coded {
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var sha: Swift.String
        public var htmlUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var commentsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var commit: GitHub.CommitSearchResultItem.Commit
        public var parents: [GitHub.CommitSearchResultItem.Parents]
        public var repository: GitHub.MinimalRepository
        public var score: Double
        public var nodeId: Swift.String
        public var author: GitHub.NullableSimpleUser?
        public var committer: GitHub.NullableGitUser?
        public var textMatches: [GitHub.CommitSearchResultItem.TextMatches]?

        public init(
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            sha: Swift.String,
            htmlUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            commentsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            commit: GitHub.CommitSearchResultItem.Commit,
            parents: [GitHub.CommitSearchResultItem.Parents],
            repository: GitHub.MinimalRepository,
            score: Double,
            nodeId: Swift.String,
            author: GitHub.NullableSimpleUser? = nil,
            committer: GitHub.NullableGitUser? = nil,
            textMatches: [GitHub.CommitSearchResultItem.TextMatches]? = nil
        ) {
            self.url = url
            self.sha = sha
            self.htmlUrl = htmlUrl
            self.commentsUrl = commentsUrl
            self.commit = commit
            self.parents = parents
            self.repository = repository
            self.score = score
            self.nodeId = nodeId
            self.author = author
            self.committer = committer
            self.textMatches = textMatches
        }
    }
}

extension GitHub.CommitSearchResultItem.Commit {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Author: Hashable, Sendable, JSON.Coded {
        public var name: Swift.String
        public var email: Swift.String
        public var date: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(name: Swift.String, email: Swift.String, date: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>) {
            self.name = name
            self.email = email
            self.date = date
        }
    }
}

extension GitHub.CommitSearchResultItem.Commit {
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

extension GitHub.CommitSearchResultItem.TextMatches {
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

extension GitHub.CommitSearchResultItem {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Commit: Hashable, Sendable, JSON.Coded {
        public var author: GitHub.CommitSearchResultItem.Commit.Author
        public var commentCount: Int64
        public var message: Swift.String
        public var tree: GitHub.CommitSearchResultItem.Commit.Tree
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var committer: GitHub.NullableGitUser?
        public var verification: GitHub.Verification?

        public init(
            author: GitHub.CommitSearchResultItem.Commit.Author,
            commentCount: Int64,
            message: Swift.String,
            tree: GitHub.CommitSearchResultItem.Commit.Tree,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            committer: GitHub.NullableGitUser? = nil,
            verification: GitHub.Verification? = nil
        ) {
            self.author = author
            self.commentCount = commentCount
            self.message = message
            self.tree = tree
            self.url = url
            self.committer = committer
            self.verification = verification
        }
    }
}

extension GitHub.CommitSearchResultItem {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Parents: Hashable, Sendable, JSON.Coded {
        public var url: Swift.String?
        public var htmlUrl: Swift.String?
        public var sha: Swift.String?

        public init(url: Swift.String? = nil, htmlUrl: Swift.String? = nil, sha: Swift.String? = nil) {
            self.url = url
            self.htmlUrl = htmlUrl
            self.sha = sha
        }
    }
}

extension GitHub.CommitSearchResultItem {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TextMatches: Hashable, Sendable, JSON.Coded {
        public var objectUrl: Swift.String?
        public var objectType: Swift.String?
        public var property: Swift.String?
        public var fragment: Swift.String?
        public var matches: [GitHub.CommitSearchResultItem.TextMatches.Matches]?

        public init(
            objectUrl: Swift.String? = nil,
            objectType: Swift.String? = nil,
            property: Swift.String? = nil,
            fragment: Swift.String? = nil,
            matches: [GitHub.CommitSearchResultItem.TextMatches.Matches]? = nil
        ) {
            self.objectUrl = objectUrl
            self.objectType = objectType
            self.property = property
            self.fragment = fragment
            self.matches = matches
        }
    }
}
