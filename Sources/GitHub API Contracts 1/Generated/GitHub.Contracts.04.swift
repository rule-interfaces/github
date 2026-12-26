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

extension GitHubContracts1.Orgs.Actions.HostedRunners.Images.Custom {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Versions: Versions.Interface, Sendable {
        public protocol Interface {
            func list(org: Swift.String, imageDefinitionId: Int64) async throws(GitHub.Failure) -> GitHubContracts1.Orgs.Actions.HostedRunners.Images.Custom.Versions.Reply.List
            func get(org: Swift.String, imageDefinitionId: Int64, version: Swift.String) async throws(GitHub.Failure) -> GitHub.ActionsHostedRunnerCustomImageVersion
            func delete(org: Swift.String, imageDefinitionId: Int64, version: Swift.String) async throws(GitHub.Failure)
        }
    }
}

extension GitHubContracts1.Orgs.Actions.HostedRunners.Images.Custom.Versions: HTTP.Interface {}

extension GitHubContracts1.Orgs.Actions.HostedRunners.Images.Custom.Versions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "orgs"
        \.org
        "actions/hosted-runners/images/custom"
        \.imageDefinitionId
        "versions"
    }
}

extension GitHubContracts1.Orgs.Actions.HostedRunners.Images.Custom.Versions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "orgs"
        \.org
        "actions/hosted-runners/images/custom"
        \.imageDefinitionId
        "versions"
        \.version
    }
}

extension GitHubContracts1.Orgs.Actions.HostedRunners.Images.Custom.Versions.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "orgs"
        \.org
        "actions/hosted-runners/images/custom"
        \.imageDefinitionId
        "versions"
        \.version
    }
}

extension GitHubContracts1.Orgs.Actions.HostedRunners.Images.Custom.Versions {
    public enum Reply {}
}

extension GitHubContracts1.Orgs.Actions.HostedRunners.Images.Custom.Versions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var totalCount: Int64
        public var imageVersions: [GitHub.ActionsHostedRunnerCustomImageVersion]

        public init(totalCount: Int64, imageVersions: [GitHub.ActionsHostedRunnerCustomImageVersion]) {
            self.totalCount = totalCount
            self.imageVersions = imageVersions
        }
    }
}
