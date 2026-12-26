public import GitHub
public import GitHub_Types
public import GitHub_Types_1
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension GitHubContracts2.Orgs.Copilot.CodeReview {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Settings: Settings.Interface, Sendable {
        public protocol Interface {
            func get(org: Swift.String) async throws(GitHub.Failure) -> GitHub.OrganizationCopilotCodeReviewSettings
            func update(org: Swift.String, _ request: GitHubContracts2.Orgs.Copilot.CodeReview.Settings.Request.Update) async throws(GitHub.Failure) -> GitHub.OrganizationCopilotCodeReviewSettings
        }
    }
}

extension GitHubContracts2.Orgs.Copilot.CodeReview.Settings: HTTP.Interface {}

extension GitHubContracts2.Orgs.Copilot.CodeReview.Settings.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "orgs"
        \.org
        "copilot/code-review/settings"
    }
}

extension GitHubContracts2.Orgs.Copilot.CodeReview.Settings.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "orgs"
        \.org
        "copilot/code-review/settings"
        HTTP.Body.json(GitHubContracts2.Orgs.Copilot.CodeReview.Settings.Request.Update.self)
    }
}

extension GitHubContracts2.Orgs.Copilot.CodeReview.Settings {
    public enum Request {}
}

extension GitHubContracts2.Orgs.Copilot.CodeReview.Settings.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var defaultReviewEffort: Swift.String?

        public init(defaultReviewEffort: Swift.String? = nil) {
            self.defaultReviewEffort = defaultReviewEffort
        }
    }
}
