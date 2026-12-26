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
    public struct DependabotAlertSecurityAdvisory: Hashable, Sendable, JSON.Coded {
        public var ghsaId: Swift.String
        public var summary: Swift.String
        public var description: Swift.String
        public var vulnerabilities: [GitHub.DependabotAlertSecurityVulnerability]
        public var severity: GitHub.DependabotAlertSecurityAdvisory.Severity
        public var cvss: GitHub.DependabotAlertSecurityAdvisory.Cvss
        public var cwes: [GitHub.DependabotAlertSecurityAdvisory.Cwes]
        public var identifiers: [GitHub.DependabotAlertSecurityAdvisory.Identifiers]
        public var references: [GitHub.DependabotAlertSecurityAdvisory.References]
        public var publishedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var cveId: Swift.String?
        public var classification: GitHub.DependabotAlertSecurityAdvisory.Classification?
        public var cvssSeverities: GitHub.CvssSeverities?
        public var epss: GitHub.SecurityAdvisoryEpss?
        public var withdrawnAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            ghsaId: Swift.String,
            summary: Swift.String,
            description: Swift.String,
            vulnerabilities: [GitHub.DependabotAlertSecurityVulnerability],
            severity: GitHub.DependabotAlertSecurityAdvisory.Severity,
            cvss: GitHub.DependabotAlertSecurityAdvisory.Cvss,
            cwes: [GitHub.DependabotAlertSecurityAdvisory.Cwes],
            identifiers: [GitHub.DependabotAlertSecurityAdvisory.Identifiers],
            references: [GitHub.DependabotAlertSecurityAdvisory.References],
            publishedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            cveId: Swift.String? = nil,
            classification: GitHub.DependabotAlertSecurityAdvisory.Classification? = nil,
            cvssSeverities: GitHub.CvssSeverities? = nil,
            epss: GitHub.SecurityAdvisoryEpss? = nil,
            withdrawnAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.ghsaId = ghsaId
            self.summary = summary
            self.description = description
            self.vulnerabilities = vulnerabilities
            self.severity = severity
            self.cvss = cvss
            self.cwes = cwes
            self.identifiers = identifiers
            self.references = references
            self.publishedAt = publishedAt
            self.updatedAt = updatedAt
            self.cveId = cveId
            self.classification = classification
            self.cvssSeverities = cvssSeverities
            self.epss = epss
            self.withdrawnAt = withdrawnAt
        }
    }
}

extension GitHub.DependabotAlertSecurityAdvisory.Severity {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "low": .low
            case "medium": .medium
            case "high": .high
            case "critical": .critical
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .low: "low"
        case .medium: "medium"
        case .high: "high"
        case .critical: "critical"
        case .other(let value): value
        }
    }
}

extension GitHub.DependabotAlertSecurityAdvisory.Classification {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "general": .general
            case "malware": .malware
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .general: "general"
        case .malware: "malware"
        case .other(let value): value
        }
    }
}

extension GitHub.DependabotAlertSecurityAdvisory.Identifiers.TypeValue {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "CVE": .cve
            case "GHSA": .ghsa
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .cve: "CVE"
        case .ghsa: "GHSA"
        case .other(let value): value
        }
    }
}

extension GitHub.DependabotAlertSecurityAdvisory.Identifiers {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cve
        case ghsa
        case other(Swift.String)
    }
}

extension GitHub.DependabotAlertSecurityAdvisory {
    public enum Severity: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case low
        case medium
        case high
        case critical
        case other(Swift.String)
    }
}

extension GitHub.DependabotAlertSecurityAdvisory {
    public enum Classification: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case general
        case malware
        case other(Swift.String)
    }
}

extension GitHub.DependabotAlertSecurityAdvisory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Cvss: Hashable, Sendable, JSON.Coded {
        public var score: Double
        public var vectorString: Swift.String?

        public init(score: Double, vectorString: Swift.String? = nil) {
            self.score = score
            self.vectorString = vectorString
        }
    }
}

extension GitHub.DependabotAlertSecurityAdvisory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Cwes: Hashable, Sendable, JSON.Coded {
        public var cweId: Swift.String
        public var name: Swift.String

        public init(cweId: Swift.String, name: Swift.String) {
            self.cweId = cweId
            self.name = name
        }
    }
}

extension GitHub.DependabotAlertSecurityAdvisory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Identifiers: Hashable, Sendable, JSON.Coded {
        public var type: GitHub.DependabotAlertSecurityAdvisory.Identifiers.TypeValue
        public var value: Swift.String

        public init(type: GitHub.DependabotAlertSecurityAdvisory.Identifiers.TypeValue, value: Swift.String) {
            self.type = type
            self.value = value
        }
    }
}

extension GitHub.DependabotAlertSecurityAdvisory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct References: Hashable, Sendable, JSON.Coded {
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>

        public init(url: Coder::Coder.Text<IETF.RFC.`3986`.URI>) {
            self.url = url
        }
    }
}
