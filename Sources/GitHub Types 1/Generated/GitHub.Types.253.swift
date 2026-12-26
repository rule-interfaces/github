public import GitHub
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RepositoryRuleLicenseComplianceScanning: Hashable, Sendable, JSON.Coded {
        public let type: GitHub.RepositoryRuleLicenseComplianceScanning.TypeValue

        public init() {
            self.type = .licenseComplianceScanning
        }

        private init(type: GitHub.RepositoryRuleLicenseComplianceScanning.TypeValue) {
            self.type = type
        }
    }
}

extension GitHub.RepositoryRuleLicenseComplianceScanning.TypeValue {
    public var description: Swift.String { rawValue }
}

extension GitHub.RepositoryRuleLicenseComplianceScanning {
    public enum TypeValue: Swift.String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case licenseComplianceScanning = "license_compliance_scanning"
    }
}
