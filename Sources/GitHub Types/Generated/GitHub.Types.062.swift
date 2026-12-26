public import Coder
public import GitHub
public import GitHub_Types_1
public import GitHub_Types_2
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CodespaceWithFullRepository: Hashable, Sendable, JSON.Coded {
        public var id: Int64
        public var name: Swift.String
        public var owner: GitHub.SimpleUser
        public var billableOwner: GitHub.SimpleUser
        public var repository: GitHub.FullRepository
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var lastUsedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var state: GitHub.CodespaceWithFullRepository.State
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var gitStatus: GitHub.CodespaceWithFullRepository.GitStatus
        public var location: GitHub.CodespaceWithFullRepository.Location
        public var webUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var machinesUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var startUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var stopUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var recentFolders: [Swift.String]
        public var displayName: Swift.String?
        public var environmentId: Swift.String?
        public var machine: GitHub.NullableCodespaceMachine?
        public var devcontainerPath: Swift.String?
        public var prebuild: Bool?
        public var idleTimeoutMinutes: Int64?
        public var publishUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var pullsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var runtimeConstraints: GitHub.CodespaceWithFullRepository.RuntimeConstraints?
        public var pendingOperation: Bool?
        public var pendingOperationDisabledReason: Swift.String?
        public var idleTimeoutNotice: Swift.String?
        public var retentionPeriodMinutes: Int64?
        public var retentionExpiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            id: Int64,
            name: Swift.String,
            owner: GitHub.SimpleUser,
            billableOwner: GitHub.SimpleUser,
            repository: GitHub.FullRepository,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            lastUsedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            state: GitHub.CodespaceWithFullRepository.State,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            gitStatus: GitHub.CodespaceWithFullRepository.GitStatus,
            location: GitHub.CodespaceWithFullRepository.Location,
            webUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            machinesUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            startUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            stopUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            recentFolders: [Swift.String],
            displayName: Swift.String? = nil,
            environmentId: Swift.String? = nil,
            machine: GitHub.NullableCodespaceMachine? = nil,
            devcontainerPath: Swift.String? = nil,
            prebuild: Bool? = nil,
            idleTimeoutMinutes: Int64? = nil,
            publishUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            pullsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            runtimeConstraints: GitHub.CodespaceWithFullRepository.RuntimeConstraints? = nil,
            pendingOperation: Bool? = nil,
            pendingOperationDisabledReason: Swift.String? = nil,
            idleTimeoutNotice: Swift.String? = nil,
            retentionPeriodMinutes: Int64? = nil,
            retentionExpiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.id = id
            self.name = name
            self.owner = owner
            self.billableOwner = billableOwner
            self.repository = repository
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.lastUsedAt = lastUsedAt
            self.state = state
            self.url = url
            self.gitStatus = gitStatus
            self.location = location
            self.webUrl = webUrl
            self.machinesUrl = machinesUrl
            self.startUrl = startUrl
            self.stopUrl = stopUrl
            self.recentFolders = recentFolders
            self.displayName = displayName
            self.environmentId = environmentId
            self.machine = machine
            self.devcontainerPath = devcontainerPath
            self.prebuild = prebuild
            self.idleTimeoutMinutes = idleTimeoutMinutes
            self.publishUrl = publishUrl
            self.pullsUrl = pullsUrl
            self.runtimeConstraints = runtimeConstraints
            self.pendingOperation = pendingOperation
            self.pendingOperationDisabledReason = pendingOperationDisabledReason
            self.idleTimeoutNotice = idleTimeoutNotice
            self.retentionPeriodMinutes = retentionPeriodMinutes
            self.retentionExpiresAt = retentionExpiresAt
        }
    }
}

extension GitHub.CodespaceWithFullRepository.State {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "Unknown": .unknown
            case "Created": .created
            case "Queued": .queued
            case "Provisioning": .provisioning
            case "Available": .available
            case "Awaiting": .awaiting
            case "Unavailable": .unavailable
            case "Deleted": .deleted
            case "Moved": .moved
            case "Shutdown": .shutdown
            case "Archived": .archived
            case "Starting": .starting
            case "ShuttingDown": .shuttingDown
            case "Failed": .failed
            case "Exporting": .exporting
            case "Updating": .updating
            case "Rebuilding": .rebuilding
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .unknown: "Unknown"
        case .created: "Created"
        case .queued: "Queued"
        case .provisioning: "Provisioning"
        case .available: "Available"
        case .awaiting: "Awaiting"
        case .unavailable: "Unavailable"
        case .deleted: "Deleted"
        case .moved: "Moved"
        case .shutdown: "Shutdown"
        case .archived: "Archived"
        case .starting: "Starting"
        case .shuttingDown: "ShuttingDown"
        case .failed: "Failed"
        case .exporting: "Exporting"
        case .updating: "Updating"
        case .rebuilding: "Rebuilding"
        case .other(let value): value
        }
    }
}

extension GitHub.CodespaceWithFullRepository.Location {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "EastUs": .eastUs
            case "SouthEastAsia": .southEastAsia
            case "WestEurope": .westEurope
            case "WestUs2": .westUs2
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .eastUs: "EastUs"
        case .southEastAsia: "SouthEastAsia"
        case .westEurope: "WestEurope"
        case .westUs2: "WestUs2"
        case .other(let value): value
        }
    }
}

extension GitHub.CodespaceWithFullRepository {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case unknown
        case created
        case queued
        case provisioning
        case available
        case awaiting
        case unavailable
        case deleted
        case moved
        case shutdown
        case archived
        case starting
        case shuttingDown
        case failed
        case exporting
        case updating
        case rebuilding
        case other(Swift.String)
    }
}

extension GitHub.CodespaceWithFullRepository {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GitStatus: Hashable, Sendable, JSON.Coded {
        public var ahead: Int64?
        public var behind: Int64?
        public var hasUnpushedChanges: Bool?
        public var hasUncommittedChanges: Bool?
        public var ref: Swift.String?

        public init(ahead: Int64? = nil, behind: Int64? = nil, hasUnpushedChanges: Bool? = nil, hasUncommittedChanges: Bool? = nil, ref: Swift.String? = nil) {
            self.ahead = ahead
            self.behind = behind
            self.hasUnpushedChanges = hasUnpushedChanges
            self.hasUncommittedChanges = hasUncommittedChanges
            self.ref = ref
        }
    }
}

extension GitHub.CodespaceWithFullRepository {
    public enum Location: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case eastUs
        case southEastAsia
        case westEurope
        case westUs2
        case other(Swift.String)
    }
}

extension GitHub.CodespaceWithFullRepository {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RuntimeConstraints: Hashable, Sendable, JSON.Coded {
        public var allowedPortPrivacySettings: [Swift.String]?

        public init(allowedPortPrivacySettings: [Swift.String]? = nil) {
            self.allowedPortPrivacySettings = allowedPortPrivacySettings
        }
    }
}
