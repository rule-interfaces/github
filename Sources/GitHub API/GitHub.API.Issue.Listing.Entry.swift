import Product_Macro

extension GitHub.API.Issue.Listing {
    // UNFROZEN: a GitHub API record; more of its fields may be read.
    @Memberwise
    public struct Entry: Equatable, Hashable, Sendable {
        public let number: GitHub.API.Issue.Number
        public let title: String
        public let body: String
        public let state: GitHub.API.Issue.State
        @Default(false)
        public let pull: Bool
        @Default([])
        public let labels: [String]
        @Default(nil)
        public let author: GitHub.API.User.Login?
    }
}
