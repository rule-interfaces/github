public import GitHub
public import GitHub_Types_1
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CopilotOrganizationDetails: Hashable, Sendable, JSON.Coded {
        public var seatBreakdown: GitHub.CopilotOrganizationSeatBreakdown
        public var publicCodeSuggestions: GitHub.CopilotOrganizationDetails.PublicCodeSuggestions
        public var seatManagementSetting: GitHub.CopilotOrganizationDetails.SeatManagementSetting
        public var ideChat: GitHub.CopilotOrganizationDetails.IdeChat?
        public var platformChat: GitHub.CopilotOrganizationDetails.PlatformChat?
        public var cli: GitHub.CopilotOrganizationDetails.Cli?
        public var planType: GitHub.CopilotOrganizationDetails.PlanType?
        @Rest
        public var additional: [Swift.String: JSON]

        public init(
            seatBreakdown: GitHub.CopilotOrganizationSeatBreakdown,
            publicCodeSuggestions: GitHub.CopilotOrganizationDetails.PublicCodeSuggestions,
            seatManagementSetting: GitHub.CopilotOrganizationDetails.SeatManagementSetting,
            ideChat: GitHub.CopilotOrganizationDetails.IdeChat? = nil,
            platformChat: GitHub.CopilotOrganizationDetails.PlatformChat? = nil,
            cli: GitHub.CopilotOrganizationDetails.Cli? = nil,
            planType: GitHub.CopilotOrganizationDetails.PlanType? = nil,
            additional: [Swift.String: JSON] = [:]
        ) {
            self.seatBreakdown = seatBreakdown
            self.publicCodeSuggestions = publicCodeSuggestions
            self.seatManagementSetting = seatManagementSetting
            self.ideChat = ideChat
            self.platformChat = platformChat
            self.cli = cli
            self.planType = planType
            self.additional = additional
        }
    }
}

extension GitHub.CopilotOrganizationDetails.PublicCodeSuggestions {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "allow": .allow
            case "block": .block
            case "unconfigured": .unconfigured
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .allow: "allow"
        case .block: "block"
        case .unconfigured: "unconfigured"
        case .other(let value): value
        }
    }
}

extension GitHub.CopilotOrganizationDetails.IdeChat {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "enabled": .enabled
            case "disabled": .disabled
            case "unconfigured": .unconfigured
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .enabled: "enabled"
        case .disabled: "disabled"
        case .unconfigured: "unconfigured"
        case .other(let value): value
        }
    }
}

extension GitHub.CopilotOrganizationDetails.PlatformChat {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "enabled": .enabled
            case "disabled": .disabled
            case "unconfigured": .unconfigured
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .enabled: "enabled"
        case .disabled: "disabled"
        case .unconfigured: "unconfigured"
        case .other(let value): value
        }
    }
}

extension GitHub.CopilotOrganizationDetails.Cli {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "enabled": .enabled
            case "disabled": .disabled
            case "unconfigured": .unconfigured
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .enabled: "enabled"
        case .disabled: "disabled"
        case .unconfigured: "unconfigured"
        case .other(let value): value
        }
    }
}

extension GitHub.CopilotOrganizationDetails.SeatManagementSetting {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "assign_all": .assignAll
            case "assign_selected": .assignSelected
            case "disabled": .disabled
            case "unconfigured": .unconfigured
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .assignAll: "assign_all"
        case .assignSelected: "assign_selected"
        case .disabled: "disabled"
        case .unconfigured: "unconfigured"
        case .other(let value): value
        }
    }
}

extension GitHub.CopilotOrganizationDetails.PlanType {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "business": .business
            case "enterprise": .enterprise
            case "access": .access
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .business: "business"
        case .enterprise: "enterprise"
        case .access: "access"
        case .other(let value): value
        }
    }
}

extension GitHub.CopilotOrganizationDetails {
    public enum PublicCodeSuggestions: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allow
        case block
        case unconfigured
        case other(Swift.String)
    }
}

extension GitHub.CopilotOrganizationDetails {
    public enum IdeChat: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case unconfigured
        case other(Swift.String)
    }
}

extension GitHub.CopilotOrganizationDetails {
    public enum PlatformChat: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case unconfigured
        case other(Swift.String)
    }
}

extension GitHub.CopilotOrganizationDetails {
    public enum Cli: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case unconfigured
        case other(Swift.String)
    }
}

extension GitHub.CopilotOrganizationDetails {
    public enum SeatManagementSetting: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case assignAll
        case assignSelected
        case disabled
        case unconfigured
        case other(Swift.String)
    }
}

extension GitHub.CopilotOrganizationDetails {
    public enum PlanType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case business
        case enterprise
        case access
        case other(Swift.String)
    }
}
