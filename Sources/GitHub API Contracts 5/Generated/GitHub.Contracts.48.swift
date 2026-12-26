public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3986
public import Form_Macros
public import GitHub
public import GitHub_Types
public import GitHub_Types_1
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_3986
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension GitHubContracts5.Repos {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Contents: Contents.Interface, Sendable {
        public protocol Interface {
            func get(
                owner: Swift.String,
                repo: Swift.String,
                path: Swift.String,
                _ query: GitHubContracts5.Repos.Contents.Request.GetQuery
            ) async throws(GitHub.Failure) -> GitHubContracts5.Repos.Contents.Reply.Get
            func replace(
                owner: Swift.String,
                repo: Swift.String,
                path: Swift.String,
                _ request: GitHubContracts5.Repos.Contents.Request.Replace
            ) async throws(GitHub.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, GitHub.FileCommit>
            func delete(owner: Swift.String, repo: Swift.String, path: Swift.String, _ request: GitHubContracts5.Repos.Contents.Request.Delete) async throws(GitHub.Failure) -> GitHub.FileCommit
        }
    }
}

extension GitHubContracts5.Repos.Contents: HTTP.Interface {}

extension GitHubContracts5.Repos.Contents.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "repos"
        \.owner
        \.repo
        "contents"
        HTTP.Segments.Reserved<Swift.String>()
        HTTP.Query.form(GitHubContracts5.Repos.Contents.Request.GetQuery.self)
    }
}

extension GitHubContracts5.Repos.Contents.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "repos"
        \.owner
        \.repo
        "contents"
        HTTP.Segments.Reserved<Swift.String>()
        HTTP.Body.json(GitHubContracts5.Repos.Contents.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<GitHub.FileCommit.Codec>>, GitHub.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(GitHub.FileCommit.coder)), or: GitHub.Failure.refusal)
    }
}

extension GitHubContracts5.Repos.Contents.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "repos"
        \.owner
        \.repo
        "contents"
        HTTP.Segments.Reserved<Swift.String>()
        HTTP.Body.json(GitHubContracts5.Repos.Contents.Request.Delete.self)
    }
}

extension GitHubContracts5.Repos.Contents {
    public enum Request {}
}

extension GitHubContracts5.Repos.Contents.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var ref: Swift.String?

        public init(ref: Swift.String? = nil) {
            self.ref = ref
        }
    }
}

extension GitHubContracts5.Repos.Contents.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var message: Swift.String
        public var content: Swift.String
        public var sha: Swift.String?
        public var branch: Swift.String?
        public var committer: GitHubContracts5.Repos.Contents.Request.Replace.Committer?
        public var author: GitHubContracts5.Repos.Contents.Request.Replace.Author?

        public init(
            message: Swift.String,
            content: Swift.String,
            sha: Swift.String? = nil,
            branch: Swift.String? = nil,
            committer: GitHubContracts5.Repos.Contents.Request.Replace.Committer? = nil,
            author: GitHubContracts5.Repos.Contents.Request.Replace.Author? = nil
        ) {
            self.message = message
            self.content = content
            self.sha = sha
            self.branch = branch
            self.committer = committer
            self.author = author
        }
    }
}

extension GitHubContracts5.Repos.Contents.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var message: Swift.String
        public var sha: Swift.String
        public var branch: Swift.String?
        public var committer: GitHubContracts5.Repos.Contents.Request.Delete.Committer?
        public var author: GitHubContracts5.Repos.Contents.Request.Delete.Author?

        public init(
            message: Swift.String,
            sha: Swift.String,
            branch: Swift.String? = nil,
            committer: GitHubContracts5.Repos.Contents.Request.Delete.Committer? = nil,
            author: GitHubContracts5.Repos.Contents.Request.Delete.Author? = nil
        ) {
            self.message = message
            self.sha = sha
            self.branch = branch
            self.committer = committer
            self.author = author
        }
    }
}

extension GitHubContracts5.Repos.Contents {
    public enum Reply {}
}

extension GitHubContracts5.Repos.Contents.Reply {
    public enum Get: Hashable, Sendable, JSON.Coded {
        indirect case list([GitHubContracts5.Repos.Contents.Reply.Get.List])
        indirect case contentFile(GitHub.ContentFile)
        indirect case contentSymlink(GitHub.ContentSymlink)
        indirect case contentSubmodule(GitHub.ContentSubmodule)
        case other(JSON)
    }
}

extension GitHubContracts5.Repos.Contents.Reply.Get.List.TypeValue {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "dir": .dir
            case "file": .file
            case "submodule": .submodule
            case "symlink": .symlink
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .dir: "dir"
        case .file: "file"
        case .submodule: "submodule"
        case .symlink: "symlink"
        case .other(let value): value
        }
    }
}

extension GitHubContracts5.Repos.Contents.Reply.Get.List {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case dir
        case file
        case submodule
        case symlink
        case other(Swift.String)
    }
}

extension GitHubContracts5.Repos.Contents.Reply.Get.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var `self`: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var git: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var html: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(self _self: Coder::Coder.Text<IETF.RFC.`3986`.URI>, git: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil, html: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil) {
            self.`self` = _self
            self.git = git
            self.html = html
        }
    }
}

extension GitHubContracts5.Repos.Contents.Reply.Get {
    public static var coder: GitHub.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("file") { return .contentFile(try GitHub.ContentFile.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("symlink") { return .contentSymlink(try GitHub.ContentSymlink.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("submodule") { return .contentSubmodule(try GitHub.ContentSubmodule.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(GitHubContracts5.Repos.Contents.Reply.Get.List.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .list(let value): try JSON.Array(GitHubContracts5.Repos.Contents.Reply.Get.List.coder).json(value)
                case .contentFile(let value): try GitHub.ContentFile.coder.json(value)
                case .contentSymlink(let value): try GitHub.ContentSymlink.coder.json(value)
                case .contentSubmodule(let value): try GitHub.ContentSubmodule.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension GitHubContracts5.Repos.Contents.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var type: GitHubContracts5.Repos.Contents.Reply.Get.List.TypeValue
        public var size: Int64
        public var name: Swift.String
        public var path: Swift.String
        public var sha: Swift.String
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        @Named("_links")
        public var links: GitHubContracts5.Repos.Contents.Reply.Get.List.Links
        public var content: Swift.String?
        public var gitUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var htmlUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var downloadUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(
            type: GitHubContracts5.Repos.Contents.Reply.Get.List.TypeValue,
            size: Int64,
            name: Swift.String,
            path: Swift.String,
            sha: Swift.String,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            links: GitHubContracts5.Repos.Contents.Reply.Get.List.Links,
            content: Swift.String? = nil,
            gitUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            htmlUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            downloadUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
        ) {
            self.type = type
            self.size = size
            self.name = name
            self.path = path
            self.sha = sha
            self.url = url
            self.links = links
            self.content = content
            self.gitUrl = gitUrl
            self.htmlUrl = htmlUrl
            self.downloadUrl = downloadUrl
        }
    }
}

extension GitHubContracts5.Repos.Contents.Request.Replace {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Committer: Hashable, Sendable, JSON.Coded {
        public var name: Swift.String
        public var email: Swift.String
        public var date: Swift.String?

        public init(name: Swift.String, email: Swift.String, date: Swift.String? = nil) {
            self.name = name
            self.email = email
            self.date = date
        }
    }
}

extension GitHubContracts5.Repos.Contents.Request.Replace {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Author: Hashable, Sendable, JSON.Coded {
        public var name: Swift.String
        public var email: Swift.String
        public var date: Swift.String?

        public init(name: Swift.String, email: Swift.String, date: Swift.String? = nil) {
            self.name = name
            self.email = email
            self.date = date
        }
    }
}

extension GitHubContracts5.Repos.Contents.Request.Delete {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Committer: Hashable, Sendable, JSON.Coded {
        public var name: Swift.String?
        public var email: Swift.String?

        public init(name: Swift.String? = nil, email: Swift.String? = nil) {
            self.name = name
            self.email = email
        }
    }
}

extension GitHubContracts5.Repos.Contents.Request.Delete {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Author: Hashable, Sendable, JSON.Coded {
        public var name: Swift.String?
        public var email: Swift.String?

        public init(name: Swift.String? = nil, email: Swift.String? = nil) {
            self.name = name
            self.email = email
        }
    }
}
