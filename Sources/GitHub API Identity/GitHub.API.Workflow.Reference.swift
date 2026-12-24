#if Identity
    public import Git
    public import GitHub_API

    extension GitHub.API.Workflow {
        @frozen public struct Reference: Hashable, Sendable {
            public let repository: GitHub.API.Repository.Slug
            public let path: Git.Path
            public let ref: Git.Ref.Name

            public init(repository: GitHub.API.Repository.Slug, path: Git.Path, ref: Git.Ref.Name) {
                self.repository = repository
                self.path = path
                self.ref = ref
            }
        }
    }

    extension GitHub.API.Workflow.Reference: LosslessStringConvertible {
        public init?(_ description: String) {
            let parts = description.split(separator: "/", maxSplits: 2, omittingEmptySubsequences: false)
            guard parts.count == 3, let repository = GitHub.API.Repository.Slug("\(parts[0])/\(parts[1])"),
                let at = parts[2].firstIndex(of: "@"), let path = Git.Path(rawValue: String(parts[2][..<at])),
                let ref = Git.Ref.Name(rawValue: String(parts[2][parts[2].index(after: at)...]))
            else { return nil }
            self.init(repository: repository, path: path, ref: ref)
        }

        public var description: String { "\(repository)/\(path)@\(ref)" }
    }
#endif
