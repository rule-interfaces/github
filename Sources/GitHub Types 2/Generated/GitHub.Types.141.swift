public import GitHub
public import GitHub_Types_1
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RepositoryRuleCodeScanning: Hashable, Sendable, JSON.Coded {
        public let type: GitHub.RepositoryRuleCodeScanning.TypeValue
        public var parameters: GitHub.RepositoryRuleCodeScanning.Parameters?

        public init(parameters: GitHub.RepositoryRuleCodeScanning.Parameters? = nil) {
            self.parameters = parameters
            self.type = .codeScanning
        }

        private init(type: GitHub.RepositoryRuleCodeScanning.TypeValue, parameters: GitHub.RepositoryRuleCodeScanning.Parameters?) {
            self.type = type
            self.parameters = parameters
        }
    }
}

extension GitHub.RepositoryRuleCodeScanning.TypeValue {
    public var description: Swift.String { rawValue }
}

extension GitHub.RepositoryRuleCodeScanning {
    public enum TypeValue: Swift.String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case codeScanning = "code_scanning"
    }
}

extension GitHub.RepositoryRuleCodeScanning {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Parameters: Hashable, Sendable, JSON.Coded {
        public var codeScanningTools: [GitHub.RepositoryRuleParamsCodeScanningTool]

        public init(codeScanningTools: [GitHub.RepositoryRuleParamsCodeScanningTool]) {
            self.codeScanningTools = codeScanningTools
        }
    }
}
