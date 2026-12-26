public import Coder
import Coder_Macros
public import GitHub
public import GitHub_Types_1
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Page: Hashable, Sendable, JSON.Coded {
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        @Named("custom_404")
        public var custom404: Bool
        public var `public`: Bool
        public var status: GitHub.Page.Status?
        public var cname: Swift.String?
        public var protectedDomainState: GitHub.Page.ProtectedDomainState?
        public var pendingDomainUnverifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var htmlUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var buildType: GitHub.Page.BuildType?
        public var source: GitHub.PagesSourceHash?
        public var httpsCertificate: GitHub.PagesHttpsCertificate?
        public var httpsEnforced: Bool?

        public init(
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            custom404: Bool,
            public: Bool,
            status: GitHub.Page.Status? = nil,
            cname: Swift.String? = nil,
            protectedDomainState: GitHub.Page.ProtectedDomainState? = nil,
            pendingDomainUnverifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            htmlUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            buildType: GitHub.Page.BuildType? = nil,
            source: GitHub.PagesSourceHash? = nil,
            httpsCertificate: GitHub.PagesHttpsCertificate? = nil,
            httpsEnforced: Bool? = nil
        ) {
            self.url = url
            self.custom404 = custom404
            self.`public` = `public`
            self.status = status
            self.cname = cname
            self.protectedDomainState = protectedDomainState
            self.pendingDomainUnverifiedAt = pendingDomainUnverifiedAt
            self.htmlUrl = htmlUrl
            self.buildType = buildType
            self.source = source
            self.httpsCertificate = httpsCertificate
            self.httpsEnforced = httpsEnforced
        }
    }
}

extension GitHub.Page.Status {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "built": .built
            case "building": .building
            case "errored": .errored
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .built: "built"
        case .building: "building"
        case .errored: "errored"
        case .other(let value): value
        }
    }
}

extension GitHub.Page.ProtectedDomainState {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "pending": .pending
            case "verified": .verified
            case "unverified": .unverified
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .pending: "pending"
        case .verified: "verified"
        case .unverified: "unverified"
        case .other(let value): value
        }
    }
}

extension GitHub.Page.BuildType {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "legacy": .legacy
            case "workflow": .workflow
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .legacy: "legacy"
        case .workflow: "workflow"
        case .other(let value): value
        }
    }
}

extension GitHub.Page {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case built
        case building
        case errored
        case other(Swift.String)
    }
}

extension GitHub.Page {
    public enum ProtectedDomainState: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case verified
        case unverified
        case other(Swift.String)
    }
}

extension GitHub.Page {
    public enum BuildType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case legacy
        case workflow
        case other(Swift.String)
    }
}
