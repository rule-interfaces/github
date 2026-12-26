public import GitHub
public import GitHub_Types
public import GitHub_Types_1
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension GitHubContracts3.Orgs.ProjectsV2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Views: Views.Interface, Sendable {
        public protocol Interface {
            var items: GitHubContracts3.Orgs.ProjectsV2.Views.Items { get }
            func create(org: Swift.String, projectNumber: Int64, _ request: GitHubContracts3.Orgs.ProjectsV2.Views.Request.Create) async throws(GitHub.Failure) -> GitHub.ProjectsV2View
        }
    }
}

extension GitHubContracts3.Orgs.ProjectsV2.Views: HTTP.Interface {}

extension GitHubContracts3.Orgs.ProjectsV2.Views.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "orgs"
        \.org
        "projectsV2"
        \.projectNumber
        "views"
        HTTP.Body.json(GitHubContracts3.Orgs.ProjectsV2.Views.Request.Create.self)
    }
}

extension GitHubContracts3.Orgs.ProjectsV2.Views {
    public enum Request {}
}

extension GitHubContracts3.Orgs.ProjectsV2.Views.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: Swift.String
        public var layout: GitHubContracts3.Orgs.ProjectsV2.Views.Request.Create.Layout
        public var filter: Swift.String?
        public var visibleFields: [Int64]?
        public var sortBy: [[GitHubContracts3.Orgs.ProjectsV2.Views.Request.Create.SortBy]]?
        public var groupBy: [Int64]?
        public var verticalGroupBy: [Int64]?

        public init(
            name: Swift.String,
            layout: GitHubContracts3.Orgs.ProjectsV2.Views.Request.Create.Layout,
            filter: Swift.String? = nil,
            visibleFields: [Int64]? = nil,
            sortBy: [[GitHubContracts3.Orgs.ProjectsV2.Views.Request.Create.SortBy]]? = nil,
            groupBy: [Int64]? = nil,
            verticalGroupBy: [Int64]? = nil
        ) {
            self.name = name
            self.layout = layout
            self.filter = filter
            self.visibleFields = visibleFields
            self.sortBy = sortBy
            self.groupBy = groupBy
            self.verticalGroupBy = verticalGroupBy
        }
    }
}

extension GitHubContracts3.Orgs.ProjectsV2.Views.Request.Create.Layout {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "table": .table
            case "board": .board
            case "roadmap": .roadmap
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .table: "table"
        case .board: "board"
        case .roadmap: "roadmap"
        case .other(let value): value
        }
    }
}

extension GitHubContracts3.Orgs.ProjectsV2.Views.Request.Create.SortBy {
    public static var coder: GitHub.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isNumber { return .integer(try Int64.coder.parse(json: json)) }
                if json.isString { return .text(try Swift.String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .integer(let value): try Int64.coder.json(value)
                case .text(let value): try Swift.String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension GitHubContracts3.Orgs.ProjectsV2.Views.Request.Create {
    public enum Layout: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case table
        case board
        case roadmap
        case other(Swift.String)
    }
}

extension GitHubContracts3.Orgs.ProjectsV2.Views.Request.Create {
    public enum SortBy: Hashable, Sendable, JSON.Coded {
        indirect case integer(Int64)
        indirect case text(Swift.String)
        case other(JSON)
    }
}
