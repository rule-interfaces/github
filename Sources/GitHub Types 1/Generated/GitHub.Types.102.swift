public import Coder
public import GitHub
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CodeScanningSarifsStatus: Hashable, Sendable, JSON.Coded {
        public var processingStatus: GitHub.CodeScanningSarifsStatus.ProcessingStatus?
        public var analysesUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var errors: [Swift.String]?

        public init(processingStatus: GitHub.CodeScanningSarifsStatus.ProcessingStatus? = nil, analysesUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil, errors: [Swift.String]? = nil) {
            self.processingStatus = processingStatus
            self.analysesUrl = analysesUrl
            self.errors = errors
        }
    }
}

extension GitHub.CodeScanningSarifsStatus.ProcessingStatus {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "pending": .pending
            case "complete": .complete
            case "failed": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .pending: "pending"
        case .complete: "complete"
        case .failed: "failed"
        case .other(let value): value
        }
    }
}

extension GitHub.CodeScanningSarifsStatus {
    public enum ProcessingStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case complete
        case failed
        case other(Swift.String)
    }
}
