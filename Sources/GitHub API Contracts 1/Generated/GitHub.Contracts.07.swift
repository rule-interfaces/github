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

extension GitHubContracts1.Orgs.Actions.HostedRunners.Images {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Partner: Partner.Interface, Sendable {
        public protocol Interface {
            func list(org: Swift.String) async throws(GitHub.Failure) -> GitHubContracts1.Orgs.Actions.HostedRunners.Images.Partner.Reply.List
        }
    }
}

extension GitHubContracts1.Orgs.Actions.HostedRunners.Images.Partner: HTTP.Interface {}

extension GitHubContracts1.Orgs.Actions.HostedRunners.Images.Partner.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "orgs"
        \.org
        "actions/hosted-runners/images/partner"
    }
}

extension GitHubContracts1.Orgs.Actions.HostedRunners.Images.Partner {
    public enum Reply {}
}

extension GitHubContracts1.Orgs.Actions.HostedRunners.Images.Partner.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var totalCount: Int64
        public var images: [GitHub.ActionsHostedRunnerCuratedImage]

        public init(totalCount: Int64, images: [GitHub.ActionsHostedRunnerCuratedImage]) {
            self.totalCount = totalCount
            self.images = images
        }
    }
}
