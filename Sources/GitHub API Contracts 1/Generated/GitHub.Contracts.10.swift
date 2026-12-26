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

extension GitHubContracts1.Orgs.Actions.HostedRunners {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct MachineSizes: MachineSizes.Interface, Sendable {
        public protocol Interface {
            func list(org: Swift.String) async throws(GitHub.Failure) -> GitHubContracts1.Orgs.Actions.HostedRunners.MachineSizes.Reply.List
        }
    }
}

extension GitHubContracts1.Orgs.Actions.HostedRunners.MachineSizes: HTTP.Interface {}

extension GitHubContracts1.Orgs.Actions.HostedRunners.MachineSizes.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "orgs"
        \.org
        "actions/hosted-runners/machine-sizes"
    }
}

extension GitHubContracts1.Orgs.Actions.HostedRunners.MachineSizes {
    public enum Reply {}
}

extension GitHubContracts1.Orgs.Actions.HostedRunners.MachineSizes.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var totalCount: Int64
        public var machineSpecs: [GitHub.ActionsHostedRunnerMachineSpec]

        public init(totalCount: Int64, machineSpecs: [GitHub.ActionsHostedRunnerMachineSpec]) {
            self.totalCount = totalCount
            self.machineSpecs = machineSpecs
        }
    }
}
