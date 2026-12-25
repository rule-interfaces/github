public import Git
public import IETF_RFC_3339
import Product_Macro
public import Tagged

extension GitHub.API {
    // UNFROZEN: a GitHub API record; more of its fields may be read.
    @Memberwise
    public struct Commit: Equatable, Hashable, Sendable {
        public let sha: Git.Object.ID
        public let node: String
        public let parents: [String]
        public let message: String
        public let author: String
        public let committed: IETF.RFC.`3339`.DateTime
    }
}

extension GitHub.API.Commit {
    public typealias Reference = Tagged<GitHub.API.Commit, String>
}
