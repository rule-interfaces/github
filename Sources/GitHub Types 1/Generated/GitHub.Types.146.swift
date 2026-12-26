public import Coder
public import GitHub
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DiffEntry: Hashable, Sendable, JSON.Coded {
        public var filename: Swift.String
        public var status: GitHub.DiffEntry.Status
        public var additions: Int64
        public var deletions: Int64
        public var changes: Int64
        public var blobUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var rawUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var sha: Swift.String?
        public var contentsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var patch: Swift.String?
        public var previousFilename: Swift.String?

        public init(
            filename: Swift.String,
            status: GitHub.DiffEntry.Status,
            additions: Int64,
            deletions: Int64,
            changes: Int64,
            blobUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            rawUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            sha: Swift.String? = nil,
            contentsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            patch: Swift.String? = nil,
            previousFilename: Swift.String? = nil
        ) {
            self.filename = filename
            self.status = status
            self.additions = additions
            self.deletions = deletions
            self.changes = changes
            self.blobUrl = blobUrl
            self.rawUrl = rawUrl
            self.sha = sha
            self.contentsUrl = contentsUrl
            self.patch = patch
            self.previousFilename = previousFilename
        }
    }
}

extension GitHub.DiffEntry.Status {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "added": .added
            case "removed": .removed
            case "modified": .modified
            case "renamed": .renamed
            case "copied": .copied
            case "changed": .changed
            case "unchanged": .unchanged
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .added: "added"
        case .removed: "removed"
        case .modified: "modified"
        case .renamed: "renamed"
        case .copied: "copied"
        case .changed: "changed"
        case .unchanged: "unchanged"
        case .other(let value): value
        }
    }
}

extension GitHub.DiffEntry {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case added
        case removed
        case modified
        case renamed
        case copied
        case changed
        case unchanged
        case other(Swift.String)
    }
}
