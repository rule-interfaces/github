public import Coder
public import GitHub
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PagesHttpsCertificate: Hashable, Sendable, JSON.Coded {
        public var state: GitHub.PagesHttpsCertificate.State
        public var description: Swift.String
        public var domains: [Swift.String]
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?

        public init(state: GitHub.PagesHttpsCertificate.State, description: Swift.String, domains: [Swift.String], expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil) {
            self.state = state
            self.description = description
            self.domains = domains
            self.expiresAt = expiresAt
        }
    }
}

extension GitHub.PagesHttpsCertificate.State {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "new": .new
            case "authorization_created": .authorizationCreated
            case "authorization_pending": .authorizationPending
            case "authorized": .authorized
            case "authorization_revoked": .authorizationRevoked
            case "issued": .issued
            case "uploaded": .uploaded
            case "approved": .approved
            case "errored": .errored
            case "bad_authz": .badAuthz
            case "destroy_pending": .destroyPending
            case "dns_changed": .dnsChanged
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .new: "new"
        case .authorizationCreated: "authorization_created"
        case .authorizationPending: "authorization_pending"
        case .authorized: "authorized"
        case .authorizationRevoked: "authorization_revoked"
        case .issued: "issued"
        case .uploaded: "uploaded"
        case .approved: "approved"
        case .errored: "errored"
        case .badAuthz: "bad_authz"
        case .destroyPending: "destroy_pending"
        case .dnsChanged: "dns_changed"
        case .other(let value): value
        }
    }
}

extension GitHub.PagesHttpsCertificate {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case new
        case authorizationCreated
        case authorizationPending
        case authorized
        case authorizationRevoked
        case issued
        case uploaded
        case approved
        case errored
        case badAuthz
        case destroyPending
        case dnsChanged
        case other(Swift.String)
    }
}
