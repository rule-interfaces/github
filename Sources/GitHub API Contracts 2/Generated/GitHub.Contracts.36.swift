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

extension GitHubContracts2.Orgs.Copilot.Policies {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CodeReview: CodeReview.Interface, Sendable {
        public protocol Interface {
            func get(org: Swift.String) async throws(GitHub.Failure) -> GitHub.OrganizationCopilotCodeReviewPolicy
            func replace(org: Swift.String, _ request: GitHubContracts2.Orgs.Copilot.Policies.CodeReview.Request.Replace) async throws(GitHub.Failure)
        }
    }
}

extension GitHubContracts2.Orgs.Copilot.Policies.CodeReview: HTTP.Interface {}

extension GitHubContracts2.Orgs.Copilot.Policies.CodeReview.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "orgs"
        \.org
        "copilot/policies/code-review"
    }
}

extension GitHubContracts2.Orgs.Copilot.Policies.CodeReview.Replace: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "orgs"
        \.org
        "copilot/policies/code-review"
        HTTP.Body.json(GitHubContracts2.Orgs.Copilot.Policies.CodeReview.Request.Replace.self)
    }
}

extension GitHubContracts2.Orgs.Copilot.Policies.CodeReview {
    public enum Request {}
}

extension GitHubContracts2.Orgs.Copilot.Policies.CodeReview.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var state: GitHubContracts2.Orgs.Copilot.Policies.CodeReview.Request.Replace.State

        public init(state: GitHubContracts2.Orgs.Copilot.Policies.CodeReview.Request.Replace.State) {
            self.state = state
        }
    }
}

extension GitHubContracts2.Orgs.Copilot.Policies.CodeReview.Request.Replace.State {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "enabled": .enabled
            case "disabled": .disabled
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .enabled: "enabled"
        case .disabled: "disabled"
        case .other(let value): value
        }
    }
}

extension GitHubContracts2.Orgs.Copilot.Policies.CodeReview.Request.Replace {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case other(Swift.String)
    }
}
