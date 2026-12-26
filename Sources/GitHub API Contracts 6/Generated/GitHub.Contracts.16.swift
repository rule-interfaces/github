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

extension GitHubContracts6.Repos.Import {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Lfs: Lfs.Interface, Sendable {
        public protocol Interface {
            func update(owner: Swift.String, repo: Swift.String, _ request: GitHubContracts6.Repos.Import.Lfs.Request.Update) async throws(GitHub.Failure) -> GitHub.Import
        }
    }
}

extension GitHubContracts6.Repos.Import.Lfs: HTTP.Interface {}

extension GitHubContracts6.Repos.Import.Lfs.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "repos"
        \.owner
        \.repo
        "import/lfs"
        HTTP.Body.json(GitHubContracts6.Repos.Import.Lfs.Request.Update.self)
    }
}

extension GitHubContracts6.Repos.Import.Lfs {
    public enum Request {}
}

extension GitHubContracts6.Repos.Import.Lfs.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var useLfs: GitHubContracts6.Repos.Import.Lfs.Request.Update.UseLfs

        public init(useLfs: GitHubContracts6.Repos.Import.Lfs.Request.Update.UseLfs) {
            self.useLfs = useLfs
        }
    }
}

extension GitHubContracts6.Repos.Import.Lfs.Request.Update.UseLfs {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "opt_in": .optIn
            case "opt_out": .optOut
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .optIn: "opt_in"
        case .optOut: "opt_out"
        case .other(let value): value
        }
    }
}

extension GitHubContracts6.Repos.Import.Lfs.Request.Update {
    public enum UseLfs: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case optIn
        case optOut
        case other(Swift.String)
    }
}
