public import GitHub
public import GitHub_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension GitHubContracts1.Orgs.Actions.HostedRunners {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Platforms: Platforms.Interface, Sendable {
        public protocol Interface {
            func list(org: Swift.String) async throws(GitHub.Failure) -> GitHubContracts1.Orgs.Actions.HostedRunners.Platforms.Reply.List
        }
    }
}

extension GitHubContracts1.Orgs.Actions.HostedRunners.Platforms: HTTP.Interface {}

extension GitHubContracts1.Orgs.Actions.HostedRunners.Platforms.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "orgs"
        \.org
        "actions/hosted-runners/platforms"
    }
}

extension GitHubContracts1.Orgs.Actions.HostedRunners.Platforms {
    public enum Reply {}
}

extension GitHubContracts1.Orgs.Actions.HostedRunners.Platforms.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var totalCount: Int64
        public var platforms: [Swift.String]

        public init(totalCount: Int64, platforms: [Swift.String]) {
            self.totalCount = totalCount
            self.platforms = platforms
        }
    }
}
