import Coder_Macros
public import Form
public import Form_Macros
public import GitHub
public import GitHub_Types
public import GitHub_Types_1
public import GitHub_Types_2
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON

extension GitHubContracts5.Repos.CodeScanning {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Analyses: Analyses.Interface, Sendable {
        public protocol Interface {
            func list(owner: Swift.String, repo: Swift.String, _ query: GitHubContracts5.Repos.CodeScanning.Analyses.Request.ListQuery) async throws(GitHub.Failure) -> [GitHub.CodeScanningAnalysis]
            func get(owner: Swift.String, repo: Swift.String, analysisId: Int64) async throws(GitHub.Failure) -> GitHub.CodeScanningAnalysis
            func delete(
                owner: Swift.String,
                repo: Swift.String,
                analysisId: Int64,
                _ query: GitHubContracts5.Repos.CodeScanning.Analyses.Request.DeleteQuery
            ) async throws(GitHub.Failure) -> GitHub.CodeScanningAnalysisDeletion
        }
    }
}

extension GitHubContracts5.Repos.CodeScanning.Analyses: HTTP.Interface {}

extension GitHubContracts5.Repos.CodeScanning.Analyses.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "repos"
        \.owner
        \.repo
        "code-scanning/analyses"
        HTTP.Query.form(GitHubContracts5.Repos.CodeScanning.Analyses.Request.ListQuery.self)
    }
}

extension GitHubContracts5.Repos.CodeScanning.Analyses.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "repos"
        \.owner
        \.repo
        "code-scanning/analyses"
        \.analysisId
    }
}

extension GitHubContracts5.Repos.CodeScanning.Analyses.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "repos"
        \.owner
        \.repo
        "code-scanning/analyses"
        \.analysisId
        HTTP.Query.form(GitHubContracts5.Repos.CodeScanning.Analyses.Request.DeleteQuery.self)
    }
}

extension GitHubContracts5.Repos.CodeScanning.Analyses {
    public enum Request {}
}

extension GitHubContracts5.Repos.CodeScanning.Analyses.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Absent(GitHubContracts5.Repos.CodeScanning.Analyses.Request.ListQuery.Sort.created)
        public let sort: GitHubContracts5.Repos.CodeScanning.Analyses.Request.ListQuery.Sort
        public var toolName: Swift.String?
        public var toolGuid: Swift.String?
        public var page: Int64?
        public var perPage: Int64?
        public var pr: Int64?
        public var ref: Swift.String?
        public var sarifId: Swift.String?
        public var direction: GitHubContracts5.Repos.CodeScanning.Analyses.Request.ListQuery.Direction?

        public init(
            toolName: Swift.String? = nil,
            toolGuid: Swift.String? = nil,
            page: Int64? = nil,
            perPage: Int64? = nil,
            pr: Int64? = nil,
            ref: Swift.String? = nil,
            sarifId: Swift.String? = nil,
            direction: GitHubContracts5.Repos.CodeScanning.Analyses.Request.ListQuery.Direction? = nil
        ) {
            self.toolName = toolName
            self.toolGuid = toolGuid
            self.page = page
            self.perPage = perPage
            self.pr = pr
            self.ref = ref
            self.sarifId = sarifId
            self.direction = direction
            self.sort = .created
        }

        private init(
            sort: GitHubContracts5.Repos.CodeScanning.Analyses.Request.ListQuery.Sort,
            toolName: Swift.String?,
            toolGuid: Swift.String?,
            page: Int64?,
            perPage: Int64?,
            pr: Int64?,
            ref: Swift.String?,
            sarifId: Swift.String?,
            direction: GitHubContracts5.Repos.CodeScanning.Analyses.Request.ListQuery.Direction?
        ) {
            self.sort = sort
            self.toolName = toolName
            self.toolGuid = toolGuid
            self.page = page
            self.perPage = perPage
            self.pr = pr
            self.ref = ref
            self.sarifId = sarifId
            self.direction = direction
        }
    }
}

extension GitHubContracts5.Repos.CodeScanning.Analyses.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var confirmDelete: Swift.String?

        public init(confirmDelete: Swift.String? = nil) {
            self.confirmDelete = confirmDelete
        }
    }
}

extension GitHubContracts5.Repos.CodeScanning.Analyses.Request.ListQuery.Direction {
    public var description: Swift.String { rawValue }
}

extension GitHubContracts5.Repos.CodeScanning.Analyses.Request.ListQuery.Sort {
    public var description: Swift.String { rawValue }
}

extension GitHubContracts5.Repos.CodeScanning.Analyses.Request.ListQuery {
    public enum Direction: Swift.String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension GitHubContracts5.Repos.CodeScanning.Analyses.Request.ListQuery {
    public enum Sort: Swift.String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case created
    }
}
