public import GitHub
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProjectsV2SingleSelectOptions: Hashable, Sendable, JSON.Coded {
        public var id: Swift.String
        public var name: GitHub.ProjectsV2SingleSelectOptions.Name
        public var description: GitHub.ProjectsV2SingleSelectOptions.Description
        public var color: Swift.String

        public init(id: Swift.String, name: GitHub.ProjectsV2SingleSelectOptions.Name, description: GitHub.ProjectsV2SingleSelectOptions.Description, color: Swift.String) {
            self.id = id
            self.name = name
            self.description = description
            self.color = color
        }
    }
}

extension GitHub.ProjectsV2SingleSelectOptions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Name: Hashable, Sendable, JSON.Coded {
        public var raw: Swift.String
        public var html: Swift.String

        public init(raw: Swift.String, html: Swift.String) {
            self.raw = raw
            self.html = html
        }
    }
}

extension GitHub.ProjectsV2SingleSelectOptions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Description: Hashable, Sendable, JSON.Coded {
        public var raw: Swift.String
        public var html: Swift.String

        public init(raw: Swift.String, html: Swift.String) {
            self.raw = raw
            self.html = html
        }
    }
}
