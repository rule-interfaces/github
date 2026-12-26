public import GitHub
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GollumEvent: Hashable, Sendable, JSON.Coded {
        public var pages: [GitHub.GollumEvent.Pages]

        public init(pages: [GitHub.GollumEvent.Pages]) {
            self.pages = pages
        }
    }
}

extension GitHub.GollumEvent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Pages: Hashable, Sendable, JSON.Coded {
        public var pageName: Swift.String?
        public var title: Swift.String?
        public var summary: Swift.String?
        public var action: Swift.String?
        public var sha: Swift.String?
        public var htmlUrl: Swift.String?

        public init(pageName: Swift.String? = nil, title: Swift.String? = nil, summary: Swift.String? = nil, action: Swift.String? = nil, sha: Swift.String? = nil, htmlUrl: Swift.String? = nil) {
            self.pageName = pageName
            self.title = title
            self.summary = summary
            self.action = action
            self.sha = sha
            self.htmlUrl = htmlUrl
        }
    }
}
