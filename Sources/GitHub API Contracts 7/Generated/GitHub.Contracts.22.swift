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

extension GitHubContracts7.Repos.Releases {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct GenerateNotes: GenerateNotes.Interface, Sendable {
        public protocol Interface {
            func create(owner: Swift.String, repo: Swift.String, _ request: GitHubContracts7.Repos.Releases.GenerateNotes.Request.Create) async throws(GitHub.Failure) -> GitHub.ReleaseNotesContent
        }
    }
}

extension GitHubContracts7.Repos.Releases.GenerateNotes: HTTP.Interface {}

extension GitHubContracts7.Repos.Releases.GenerateNotes.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "repos"
        \.owner
        \.repo
        "releases/generate-notes"
        HTTP.Body.json(GitHubContracts7.Repos.Releases.GenerateNotes.Request.Create.self)
    }
}

extension GitHubContracts7.Repos.Releases.GenerateNotes {
    public enum Request {}
}

extension GitHubContracts7.Repos.Releases.GenerateNotes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var tagName: Swift.String
        public var targetCommitish: Swift.String?
        public var previousTagName: Swift.String?
        public var configurationFilePath: Swift.String?

        public init(tagName: Swift.String, targetCommitish: Swift.String? = nil, previousTagName: Swift.String? = nil, configurationFilePath: Swift.String? = nil) {
            self.tagName = tagName
            self.targetCommitish = targetCommitish
            self.previousTagName = previousTagName
            self.configurationFilePath = configurationFilePath
        }
    }
}
