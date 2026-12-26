public import Coder
public import GitHub
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NetworkConfiguration: Hashable, Sendable, JSON.Coded {
        public var id: Swift.String
        public var name: Swift.String
        public var computeService: GitHub.NetworkConfiguration.ComputeService?
        public var networkSettingsIds: [Swift.String]?
        public var failoverNetworkSettingsIds: [Swift.String]?
        public var failoverNetworkEnabled: Bool?
        public var createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            id: Swift.String,
            name: Swift.String,
            computeService: GitHub.NetworkConfiguration.ComputeService? = nil,
            networkSettingsIds: [Swift.String]? = nil,
            failoverNetworkSettingsIds: [Swift.String]? = nil,
            failoverNetworkEnabled: Bool? = nil,
            createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.id = id
            self.name = name
            self.computeService = computeService
            self.networkSettingsIds = networkSettingsIds
            self.failoverNetworkSettingsIds = failoverNetworkSettingsIds
            self.failoverNetworkEnabled = failoverNetworkEnabled
            self.createdOn = createdOn
        }
    }
}

extension GitHub.NetworkConfiguration.ComputeService {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "none": .none
            case "actions": .actions
            case "codespaces": .codespaces
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .none: "none"
        case .actions: "actions"
        case .codespaces: "codespaces"
        case .other(let value): value
        }
    }
}

extension GitHub.NetworkConfiguration {
    public enum ComputeService: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case actions
        case codespaces
        case other(Swift.String)
    }
}
