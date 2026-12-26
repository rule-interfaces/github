public import Coder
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
    public struct GlobalAdvisory: Hashable, Sendable, JSON.Coded {
        public var ghsaId: Swift.String
        public var url: Swift.String
        public var htmlUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var summary: Swift.String
        public var type: GitHub.GlobalAdvisory.TypeValue
        public var severity: GitHub.GlobalAdvisory.Severity
        public var publishedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var cveId: Swift.String?
        public var repositoryAdvisoryUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var description: Swift.String?
        public var sourceCodeLocation: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var identifiers: [GitHub.GlobalAdvisory.Identifiers]?
        public var references: [Swift.String]?
        public var githubReviewedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var nvdPublishedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var withdrawnAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var vulnerabilities: [GitHub.Vulnerability]?
        public var cvss: GitHub.GlobalAdvisory.Cvss?
        public var cvssSeverities: GitHub.CvssSeverities?
        public var epss: GitHub.SecurityAdvisoryEpss?
        public var cwes: [GitHub.GlobalAdvisory.Cwes]?
        public var credits: [GitHub.GlobalAdvisory.Credits]?

        public init(
            ghsaId: Swift.String,
            url: Swift.String,
            htmlUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            summary: Swift.String,
            type: GitHub.GlobalAdvisory.TypeValue,
            severity: GitHub.GlobalAdvisory.Severity,
            publishedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            cveId: Swift.String? = nil,
            repositoryAdvisoryUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            description: Swift.String? = nil,
            sourceCodeLocation: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            identifiers: [GitHub.GlobalAdvisory.Identifiers]? = nil,
            references: [Swift.String]? = nil,
            githubReviewedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            nvdPublishedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            withdrawnAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            vulnerabilities: [GitHub.Vulnerability]? = nil,
            cvss: GitHub.GlobalAdvisory.Cvss? = nil,
            cvssSeverities: GitHub.CvssSeverities? = nil,
            epss: GitHub.SecurityAdvisoryEpss? = nil,
            cwes: [GitHub.GlobalAdvisory.Cwes]? = nil,
            credits: [GitHub.GlobalAdvisory.Credits]? = nil
        ) {
            self.ghsaId = ghsaId
            self.url = url
            self.htmlUrl = htmlUrl
            self.summary = summary
            self.type = type
            self.severity = severity
            self.publishedAt = publishedAt
            self.updatedAt = updatedAt
            self.cveId = cveId
            self.repositoryAdvisoryUrl = repositoryAdvisoryUrl
            self.description = description
            self.sourceCodeLocation = sourceCodeLocation
            self.identifiers = identifiers
            self.references = references
            self.githubReviewedAt = githubReviewedAt
            self.nvdPublishedAt = nvdPublishedAt
            self.withdrawnAt = withdrawnAt
            self.vulnerabilities = vulnerabilities
            self.cvss = cvss
            self.cvssSeverities = cvssSeverities
            self.epss = epss
            self.cwes = cwes
            self.credits = credits
        }
    }
}

extension GitHub.GlobalAdvisory.TypeValue {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "reviewed": .reviewed
            case "unreviewed": .unreviewed
            case "malware": .malware
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .reviewed: "reviewed"
        case .unreviewed: "unreviewed"
        case .malware: "malware"
        case .other(let value): value
        }
    }
}

extension GitHub.GlobalAdvisory.Severity {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "critical": .critical
            case "high": .high
            case "medium": .medium
            case "low": .low
            case "unknown": .unknown
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .critical: "critical"
        case .high: "high"
        case .medium: "medium"
        case .low: "low"
        case .unknown: "unknown"
        case .other(let value): value
        }
    }
}

extension GitHub.GlobalAdvisory.Identifiers.TypeValue {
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

extension GitHub.GlobalAdvisory.Identifiers {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cve
        case ghsa
        case other(Swift.String)
    }
}

extension GitHub.GlobalAdvisory.Credits.TypeValue {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "analyst": .analyst
            case "finder": .finder
            case "reporter": .reporter
            case "coordinator": .coordinator
            case "remediation_developer": .remediationDeveloper
            case "remediation_reviewer": .remediationReviewer
            case "remediation_verifier": .remediationVerifier
            case "tool": .tool
            case "sponsor": .sponsor
            case "other": .other
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .analyst: "analyst"
        case .finder: "finder"
        case .reporter: "reporter"
        case .coordinator: "coordinator"
        case .remediationDeveloper: "remediation_developer"
        case .remediationReviewer: "remediation_reviewer"
        case .remediationVerifier: "remediation_verifier"
        case .tool: "tool"
        case .sponsor: "sponsor"
        case .other: "other"
        case .otherValue(let value): value
        }
    }
}

extension GitHub.GlobalAdvisory.Credits {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case analyst
        case finder
        case reporter
        case coordinator
        case remediationDeveloper
        case remediationReviewer
        case remediationVerifier
        case tool
        case sponsor
        case other
        case otherValue(Swift.String)
    }
}

extension GitHub.GlobalAdvisory {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case reviewed
        case unreviewed
        case malware
        case other(Swift.String)
    }
}

extension GitHub.GlobalAdvisory {
    public enum Severity: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case critical
        case high
        case medium
        case low
        case unknown
        case other(Swift.String)
    }
}

extension GitHub.GlobalAdvisory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Identifiers: Hashable, Sendable, JSON.Coded {
        public var type: GitHub.GlobalAdvisory.Identifiers.TypeValue
        public var value: Swift.String

        public init(type: GitHub.GlobalAdvisory.Identifiers.TypeValue, value: Swift.String) {
            self.type = type
            self.value = value
        }
    }
}

extension GitHub.GlobalAdvisory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Cvss: Hashable, Sendable, JSON.Coded {
        public var vectorString: Swift.String?
        public var score: Double?

        public init(vectorString: Swift.String? = nil, score: Double? = nil) {
            self.vectorString = vectorString
            self.score = score
        }
    }
}

extension GitHub.GlobalAdvisory {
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

extension GitHub.GlobalAdvisory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Credits: Hashable, Sendable, JSON.Coded {
        public var user: GitHub.SimpleUser
        public var type: GitHub.GlobalAdvisory.Credits.TypeValue

        public init(user: GitHub.SimpleUser, type: GitHub.GlobalAdvisory.Credits.TypeValue) {
            self.user = user
            self.type = type
        }
    }
}
