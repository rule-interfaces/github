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
    public struct Custom: Custom.Interface, Sendable {
        public protocol Interface {
            var versions: GitHubContracts1.Orgs.Actions.HostedRunners.Images.Custom.Versions { get }
            func list(org: Swift.String) async throws(GitHub.Failure) -> GitHubContracts1.Orgs.Actions.HostedRunners.Images.Custom.Reply.List
            func get(org: Swift.String, imageDefinitionId: Int64) async throws(GitHub.Failure) -> GitHub.ActionsHostedRunnerCustomImage
            func delete(org: Swift.String, imageDefinitionId: Int64) async throws(GitHub.Failure)
        }
    }
}

extension GitHubContracts1.Orgs.Actions.HostedRunners.Images.Custom: HTTP.Interface {}

extension GitHubContracts1.Orgs.Actions.HostedRunners.Images.Custom.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "orgs"
        \.org
        "actions/hosted-runners/images/custom"
    }
}

extension GitHubContracts1.Orgs.Actions.HostedRunners.Images.Custom.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "orgs"
        \.org
        "actions/hosted-runners/images/custom"
        \.imageDefinitionId
    }
}

extension GitHubContracts1.Orgs.Actions.HostedRunners.Images.Custom.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "orgs"
        \.org
        "actions/hosted-runners/images/custom"
        \.imageDefinitionId
    }
}

extension GitHubContracts1.Orgs.Actions.HostedRunners.Images.Custom {
    public enum Reply {}
}

extension GitHubContracts1.Orgs.Actions.HostedRunners.Images.Custom.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var totalCount: Int64
        public var images: [GitHub.ActionsHostedRunnerCustomImage]

        public init(totalCount: Int64, images: [GitHub.ActionsHostedRunnerCustomImage]) {
            self.totalCount = totalCount
            self.images = images
        }
    }
}
