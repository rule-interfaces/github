public import GitHub
public import GitHub_Types_1
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecretScanningLocation: Hashable, Sendable, JSON.Coded {
        public var type: GitHub.SecretScanningLocation.TypeValue?
        public var details: GitHub.SecretScanningLocation.Details?

        public init(type: GitHub.SecretScanningLocation.TypeValue? = nil, details: GitHub.SecretScanningLocation.Details? = nil) {
            self.type = type
            self.details = details
        }
    }
}

extension GitHub.SecretScanningLocation.TypeValue {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "commit": .commit
            case "wiki_commit": .wikiCommit
            case "issue_title": .issueTitle
            case "issue_body": .issueBody
            case "issue_comment": .issueComment
            case "discussion_title": .discussionTitle
            case "discussion_body": .discussionBody
            case "discussion_comment": .discussionComment
            case "pull_request_title": .pullRequestTitle
            case "pull_request_body": .pullRequestBody
            case "pull_request_comment": .pullRequestComment
            case "pull_request_review": .pullRequestReview
            case "pull_request_review_comment": .pullRequestReviewComment
            case "actions_log": .actionsLog
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .commit: "commit"
        case .wikiCommit: "wiki_commit"
        case .issueTitle: "issue_title"
        case .issueBody: "issue_body"
        case .issueComment: "issue_comment"
        case .discussionTitle: "discussion_title"
        case .discussionBody: "discussion_body"
        case .discussionComment: "discussion_comment"
        case .pullRequestTitle: "pull_request_title"
        case .pullRequestBody: "pull_request_body"
        case .pullRequestComment: "pull_request_comment"
        case .pullRequestReview: "pull_request_review"
        case .pullRequestReviewComment: "pull_request_review_comment"
        case .actionsLog: "actions_log"
        case .other(let value): value
        }
    }
}

extension GitHub.SecretScanningLocation.Details {
    public static var coder: GitHub.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && GitHub.has(json, ["path", "start_line", "end_line", "start_column", "end_column", "blob_sha", "blob_url", "commit_sha", "commit_url"]) {
                    return .secretScanningLocationCommit(try GitHub.SecretScanningLocationCommit.coder.parse(json: json))
                }
                if json.isObject && GitHub.has(json, ["path", "start_line", "end_line", "start_column", "end_column", "blob_sha", "page_url", "commit_sha", "commit_url"]) {
                    return .secretScanningLocationWikiCommit(try GitHub.SecretScanningLocationWikiCommit.coder.parse(json: json))
                }
                if json.isObject && GitHub.has(json, ["path", "start_line", "end_line", "start_column", "end_column"]) {
                    return .secretScanningLocationActionsLog(try GitHub.SecretScanningLocationActionsLog.coder.parse(json: json))
                }
                if json.isObject && GitHub.has(json, ["issue_title_url"]) { return .secretScanningLocationIssueTitle(try GitHub.SecretScanningLocationIssueTitle.coder.parse(json: json)) }
                if json.isObject && GitHub.has(json, ["issue_body_url"]) { return .secretScanningLocationIssueBody(try GitHub.SecretScanningLocationIssueBody.coder.parse(json: json)) }
                if json.isObject && GitHub.has(json, ["issue_comment_url"]) { return .secretScanningLocationIssueComment(try GitHub.SecretScanningLocationIssueComment.coder.parse(json: json)) }
                if json.isObject && GitHub.has(json, ["discussion_title_url"]) {
                    return .secretScanningLocationDiscussionTitle(try GitHub.SecretScanningLocationDiscussionTitle.coder.parse(json: json))
                }
                if json.isObject && GitHub.has(json, ["discussion_body_url"]) { return .secretScanningLocationDiscussionBody(try GitHub.SecretScanningLocationDiscussionBody.coder.parse(json: json)) }
                if json.isObject && GitHub.has(json, ["discussion_comment_url"]) {
                    return .secretScanningLocationDiscussionComment(try GitHub.SecretScanningLocationDiscussionComment.coder.parse(json: json))
                }
                if json.isObject && GitHub.has(json, ["pull_request_title_url"]) {
                    return .secretScanningLocationPullRequestTitle(try GitHub.SecretScanningLocationPullRequestTitle.coder.parse(json: json))
                }
                if json.isObject && GitHub.has(json, ["pull_request_body_url"]) {
                    return .secretScanningLocationPullRequestBody(try GitHub.SecretScanningLocationPullRequestBody.coder.parse(json: json))
                }
                if json.isObject && GitHub.has(json, ["pull_request_comment_url"]) {
                    return .secretScanningLocationPullRequestComment(try GitHub.SecretScanningLocationPullRequestComment.coder.parse(json: json))
                }
                if json.isObject && GitHub.has(json, ["pull_request_review_url"]) {
                    return .secretScanningLocationPullRequestReview(try GitHub.SecretScanningLocationPullRequestReview.coder.parse(json: json))
                }
                if json.isObject && GitHub.has(json, ["pull_request_review_comment_url"]) {
                    return .secretScanningLocationPullRequestReviewComment(try GitHub.SecretScanningLocationPullRequestReviewComment.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .secretScanningLocationCommit(let value): try GitHub.SecretScanningLocationCommit.coder.json(value)
                case .secretScanningLocationWikiCommit(let value): try GitHub.SecretScanningLocationWikiCommit.coder.json(value)
                case .secretScanningLocationIssueTitle(let value): try GitHub.SecretScanningLocationIssueTitle.coder.json(value)
                case .secretScanningLocationIssueBody(let value): try GitHub.SecretScanningLocationIssueBody.coder.json(value)
                case .secretScanningLocationIssueComment(let value): try GitHub.SecretScanningLocationIssueComment.coder.json(value)
                case .secretScanningLocationDiscussionTitle(let value): try GitHub.SecretScanningLocationDiscussionTitle.coder.json(value)
                case .secretScanningLocationDiscussionBody(let value): try GitHub.SecretScanningLocationDiscussionBody.coder.json(value)
                case .secretScanningLocationDiscussionComment(let value): try GitHub.SecretScanningLocationDiscussionComment.coder.json(value)
                case .secretScanningLocationPullRequestTitle(let value): try GitHub.SecretScanningLocationPullRequestTitle.coder.json(value)
                case .secretScanningLocationPullRequestBody(let value): try GitHub.SecretScanningLocationPullRequestBody.coder.json(value)
                case .secretScanningLocationPullRequestComment(let value): try GitHub.SecretScanningLocationPullRequestComment.coder.json(value)
                case .secretScanningLocationPullRequestReview(let value): try GitHub.SecretScanningLocationPullRequestReview.coder.json(value)
                case .secretScanningLocationPullRequestReviewComment(let value): try GitHub.SecretScanningLocationPullRequestReviewComment.coder.json(value)
                case .secretScanningLocationActionsLog(let value): try GitHub.SecretScanningLocationActionsLog.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension GitHub.SecretScanningLocation {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case commit
        case wikiCommit
        case issueTitle
        case issueBody
        case issueComment
        case discussionTitle
        case discussionBody
        case discussionComment
        case pullRequestTitle
        case pullRequestBody
        case pullRequestComment
        case pullRequestReview
        case pullRequestReviewComment
        case actionsLog
        case other(Swift.String)
    }
}

extension GitHub.SecretScanningLocation {
    public enum Details: Hashable, Sendable, JSON.Coded {
        indirect case secretScanningLocationCommit(GitHub.SecretScanningLocationCommit)
        indirect case secretScanningLocationWikiCommit(GitHub.SecretScanningLocationWikiCommit)
        indirect case secretScanningLocationIssueTitle(GitHub.SecretScanningLocationIssueTitle)
        indirect case secretScanningLocationIssueBody(GitHub.SecretScanningLocationIssueBody)
        indirect case secretScanningLocationIssueComment(GitHub.SecretScanningLocationIssueComment)
        indirect case secretScanningLocationDiscussionTitle(GitHub.SecretScanningLocationDiscussionTitle)
        indirect case secretScanningLocationDiscussionBody(GitHub.SecretScanningLocationDiscussionBody)
        indirect case secretScanningLocationDiscussionComment(GitHub.SecretScanningLocationDiscussionComment)
        indirect case secretScanningLocationPullRequestTitle(GitHub.SecretScanningLocationPullRequestTitle)
        indirect case secretScanningLocationPullRequestBody(GitHub.SecretScanningLocationPullRequestBody)
        indirect case secretScanningLocationPullRequestComment(GitHub.SecretScanningLocationPullRequestComment)
        indirect case secretScanningLocationPullRequestReview(GitHub.SecretScanningLocationPullRequestReview)
        indirect case secretScanningLocationPullRequestReviewComment(GitHub.SecretScanningLocationPullRequestReviewComment)
        indirect case secretScanningLocationActionsLog(GitHub.SecretScanningLocationActionsLog)
        case other(JSON)
    }
}
