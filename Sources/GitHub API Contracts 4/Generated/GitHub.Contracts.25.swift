public import Coder
public import GitHub
public import GitHub_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension GitHubContracts4.Repos.Actions.Runners {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Deprecations: Deprecations.Interface, Sendable {
        public protocol Interface {
            func get(owner: Swift.String, repo: Swift.String, version: Swift.String) async throws(GitHub.Failure) -> GitHubContracts4.Repos.Actions.Runners.Deprecations.Reply.Get
        }
    }
}

extension GitHubContracts4.Repos.Actions.Runners.Deprecations: HTTP.Interface {}

extension GitHubContracts4.Repos.Actions.Runners.Deprecations.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "repos"
        \.owner
        \.repo
        "actions/runners/deprecations"
        \.version
    }
}

extension GitHubContracts4.Repos.Actions.Runners.Deprecations {
    public enum Reply {}
}

extension GitHubContracts4.Repos.Actions.Runners.Deprecations.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var runnerVersion: Swift.String
        public var registrationDeprecatesAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var runtimeDeprecatesAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            runnerVersion: Swift.String,
            registrationDeprecatesAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            runtimeDeprecatesAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.runnerVersion = runnerVersion
            self.registrationDeprecatesAt = registrationDeprecatesAt
            self.runtimeDeprecatesAt = runtimeDeprecatesAt
        }
    }
}
