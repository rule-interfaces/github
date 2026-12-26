public import Form
public import Form_Macros
public import GitHub
public import GitHub_Types
public import GitHub_Types_1
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension GitHubContracts10.Users {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Hovercard: Hovercard.Interface, Sendable {
        public protocol Interface {
            func get(username: Swift.String, _ query: GitHubContracts10.Users.Hovercard.Request.GetQuery) async throws(GitHub.Failure) -> GitHub.Hovercard
        }
    }
}

extension GitHubContracts10.Users.Hovercard: HTTP.Interface {}

extension GitHubContracts10.Users.Hovercard.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "users"
        \.username
        "hovercard"
        HTTP.Query.form(GitHubContracts10.Users.Hovercard.Request.GetQuery.self)
    }
}

extension GitHubContracts10.Users.Hovercard {
    public enum Request {}
}

extension GitHubContracts10.Users.Hovercard.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var subjectType: GitHubContracts10.Users.Hovercard.Request.GetQuery.SubjectType?
        public var subjectId: Swift.String?

        public init(subjectType: GitHubContracts10.Users.Hovercard.Request.GetQuery.SubjectType? = nil, subjectId: Swift.String? = nil) {
            self.subjectType = subjectType
            self.subjectId = subjectId
        }
    }
}

extension GitHubContracts10.Users.Hovercard.Request.GetQuery.SubjectType {
    public var description: Swift.String { rawValue }
}

extension GitHubContracts10.Users.Hovercard.Request.GetQuery {
    public enum SubjectType: Swift.String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case organization
        case repository
        case issue
        case pullRequest = "pull_request"
    }
}
