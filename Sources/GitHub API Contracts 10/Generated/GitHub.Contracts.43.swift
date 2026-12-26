public import GitHub
public import GitHub_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension GitHubContracts10.User {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ProjectsV2: ProjectsV2.Interface, Sendable {
        public protocol Interface {
            func drafts(userId: Swift.String, projectNumber: Int64, _ request: GitHubContracts10.User.ProjectsV2.Request.Drafts) async throws(GitHub.Failure) -> GitHub.ProjectsV2ItemSimple
        }
    }
}

extension GitHubContracts10.User.ProjectsV2: HTTP.Interface {}

extension GitHubContracts10.User.ProjectsV2.Drafts: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "user"
        \.userId
        "projectsV2"
        \.projectNumber
        "drafts"
        HTTP.Body.json(GitHubContracts10.User.ProjectsV2.Request.Drafts.self)
    }
}

extension GitHubContracts10.User.ProjectsV2 {
    public enum Request {}
}

extension GitHubContracts10.User.ProjectsV2.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Drafts: Hashable, Sendable, JSON.Coded {
        public var title: Swift.String
        public var body: Swift.String?

        public init(title: Swift.String, body: Swift.String? = nil) {
            self.title = title
            self.body = body
        }
    }
}
