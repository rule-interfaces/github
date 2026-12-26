public import GitHub
public import GitHub_Types
public import GitHub_Types_1
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension GitHubContracts6.Repos.Pages {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Deployments: Deployments.Interface, Sendable {
        public protocol Interface {
            func create(owner: Swift.String, repo: Swift.String, _ request: GitHubContracts6.Repos.Pages.Deployments.Request.Create) async throws(GitHub.Failure) -> GitHub.PageDeployment
            func get(owner: Swift.String, repo: Swift.String, pagesDeploymentId: GitHub.PagesDeploymentIdForm) async throws(GitHub.Failure) -> GitHub.PagesDeploymentStatus
            func cancel(owner: Swift.String, repo: Swift.String, pagesDeploymentId: GitHub.PagesDeploymentIdForm) async throws(GitHub.Failure)
        }
    }
}

extension GitHubContracts6.Repos.Pages.Deployments: HTTP.Interface {}

extension GitHubContracts6.Repos.Pages.Deployments.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "repos"
        \.owner
        \.repo
        "pages/deployments"
        HTTP.Body.json(GitHubContracts6.Repos.Pages.Deployments.Request.Create.self)
    }
}

extension GitHubContracts6.Repos.Pages.Deployments.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "repos"
        \.owner
        \.repo
        "pages/deployments"
        HTTP.Segment.form(GitHub.PagesDeploymentIdForm.self)
    }
}

extension GitHubContracts6.Repos.Pages.Deployments.Cancel: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "repos"
        \.owner
        \.repo
        "pages/deployments"
        HTTP.Segment.form(GitHub.PagesDeploymentIdForm.self)
        "cancel"
    }
}

extension GitHubContracts6.Repos.Pages.Deployments {
    public enum Request {}
}

extension GitHubContracts6.Repos.Pages.Deployments.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var pagesBuildVersion: Swift.String
        public var oidcToken: Swift.String
        public var artifactId: Double?
        public var artifactUrl: Swift.String?
        public var environment: Swift.String?

        public init(pagesBuildVersion: Swift.String, oidcToken: Swift.String, artifactId: Double? = nil, artifactUrl: Swift.String? = nil, environment: Swift.String? = nil) {
            self.pagesBuildVersion = pagesBuildVersion
            self.oidcToken = oidcToken
            self.artifactId = artifactId
            self.artifactUrl = artifactUrl
            self.environment = environment
        }
    }
}
