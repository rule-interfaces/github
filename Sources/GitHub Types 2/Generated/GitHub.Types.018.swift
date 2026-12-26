public import Coder
public import GitHub
public import GitHub_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ActionsHostedRunner: Hashable, Sendable, JSON.Coded {
        public var id: Int64
        public var name: Swift.String
        public var machineSizeDetails: GitHub.ActionsHostedRunnerMachineSpec
        public var status: GitHub.ActionsHostedRunner.Status
        public var platform: Swift.String
        public var publicIpEnabled: Bool
        public var runnerGroupId: Int64?
        public var imageDetails: GitHub.NullableActionsHostedRunnerPoolImage?
        public var maximumRunners: Int64?
        public var publicIps: [GitHub.PublicIp]?
        public var lastActiveOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var imageGen: Bool?

        public init(
            id: Int64,
            name: Swift.String,
            machineSizeDetails: GitHub.ActionsHostedRunnerMachineSpec,
            status: GitHub.ActionsHostedRunner.Status,
            platform: Swift.String,
            publicIpEnabled: Bool,
            runnerGroupId: Int64? = nil,
            imageDetails: GitHub.NullableActionsHostedRunnerPoolImage? = nil,
            maximumRunners: Int64? = nil,
            publicIps: [GitHub.PublicIp]? = nil,
            lastActiveOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            imageGen: Bool? = nil
        ) {
            self.id = id
            self.name = name
            self.machineSizeDetails = machineSizeDetails
            self.status = status
            self.platform = platform
            self.publicIpEnabled = publicIpEnabled
            self.runnerGroupId = runnerGroupId
            self.imageDetails = imageDetails
            self.maximumRunners = maximumRunners
            self.publicIps = publicIps
            self.lastActiveOn = lastActiveOn
            self.imageGen = imageGen
        }
    }
}

extension GitHub.ActionsHostedRunner.Status {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "Ready": .ready
            case "Provisioning": .provisioning
            case "Shutdown": .shutdown
            case "Deleting": .deleting
            case "Stuck": .stuck
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .ready: "Ready"
        case .provisioning: "Provisioning"
        case .shutdown: "Shutdown"
        case .deleting: "Deleting"
        case .stuck: "Stuck"
        case .other(let value): value
        }
    }
}

extension GitHub.ActionsHostedRunner {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ready
        case provisioning
        case shutdown
        case deleting
        case stuck
        case other(Swift.String)
    }
}
