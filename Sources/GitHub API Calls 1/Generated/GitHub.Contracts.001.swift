public import GitHub
public import GitHub_API_Contracts_10
public import GitHub_API_Contracts_11
public import GitHub_API_Contracts_12
public import GitHub_API_Contracts_7
public import GitHub_API_Contracts_8
public import GitHub_API_Contracts_9
public import GitHub_Types
public import GitHub_Types_2
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension GitHubContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var advisories: GitHubContracts7.Advisories { get }
            var agents: GitHubContracts8.Agents { get }
            var app: GitHubContracts8.App { get }
            var appManifests: GitHubContracts8.AppManifests { get }
            var applications: GitHubContracts9.Applications { get }
            var apps: GitHubContracts9.Apps { get }
            var assignments: GitHubContracts9.Assignments { get }
            var classrooms: GitHubContracts9.Classrooms { get }
            var codesOfConduct: GitHubContracts9.CodesOfConduct { get }
            var credentials: GitHubContracts9.Credentials { get }
            var emojis: GitHubContracts9.Emojis { get }
            var enterprises: GitHubContracts9.Enterprises { get }
            var events: GitHubContracts9.Events { get }
            var feeds: GitHubContracts9.Feeds { get }
            var gists: GitHubContracts9.Gists { get }
            var gitignore: GitHubContracts9.Gitignore { get }
            var installation: GitHubContracts9.Installation { get }
            var issues: GitHubContracts9.Issues { get }
            var licenses: GitHubContracts9.Licenses { get }
            var markdown: GitHubContracts9.Markdown { get }
            var marketplaceListing: GitHubContracts9.MarketplaceListing { get }
            var meta: GitHubContracts9.Meta { get }
            var networks: GitHubContracts9.Networks { get }
            var notifications: GitHubContracts9.Notifications { get }
            var octocat: GitHubContracts9.Octocat { get }
            var organizations: GitHubContracts9.Organizations { get }
            var orgs: GitHubContracts12.Orgs { get }
            var rateLimit: GitHubContracts9.RateLimit { get }
            var repos: GitHubContracts12.Repos { get }
            var repositories: GitHubContracts9.Repositories { get }
            var search: GitHubContracts9.Search { get }
            var teams: GitHubContracts9.Teams { get }
            var user: GitHubContracts10.User { get }
            var users: GitHubContracts10.Users { get }
            var versions: GitHubContracts11.Versions { get }
            var zen: GitHubContracts11.Zen { get }
            func get() async throws(GitHub.Failure) -> GitHub.Root
        }
    }
}

extension GitHubContracts.API: HTTP.Interface {}

extension GitHubContracts.API.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
    }
}

extension GitHubContracts.API {
    public typealias Advisories = GitHubContracts7.Advisories
}

extension GitHubContracts.API {
    public typealias Agents = GitHubContracts8.Agents
}

extension GitHubContracts.API {
    public typealias App = GitHubContracts8.App
}

extension GitHubContracts.API {
    public typealias AppManifests = GitHubContracts8.AppManifests
}

extension GitHubContracts.API {
    public typealias Applications = GitHubContracts9.Applications
}

extension GitHubContracts.API {
    public typealias Apps = GitHubContracts9.Apps
}

extension GitHubContracts.API {
    public typealias Assignments = GitHubContracts9.Assignments
}

extension GitHubContracts.API {
    public typealias Classrooms = GitHubContracts9.Classrooms
}

extension GitHubContracts.API {
    public typealias CodesOfConduct = GitHubContracts9.CodesOfConduct
}

extension GitHubContracts.API {
    public typealias Credentials = GitHubContracts9.Credentials
}

extension GitHubContracts.API {
    public typealias Emojis = GitHubContracts9.Emojis
}

extension GitHubContracts.API {
    public typealias Enterprises = GitHubContracts9.Enterprises
}

extension GitHubContracts.API {
    public typealias Events = GitHubContracts9.Events
}

extension GitHubContracts.API {
    public typealias Feeds = GitHubContracts9.Feeds
}

extension GitHubContracts.API {
    public typealias Gists = GitHubContracts9.Gists
}

extension GitHubContracts.API {
    public typealias Gitignore = GitHubContracts9.Gitignore
}

extension GitHubContracts.API {
    public typealias Installation = GitHubContracts9.Installation
}

extension GitHubContracts.API {
    public typealias Issues = GitHubContracts9.Issues
}

extension GitHubContracts.API {
    public typealias Licenses = GitHubContracts9.Licenses
}

extension GitHubContracts.API {
    public typealias Markdown = GitHubContracts9.Markdown
}

extension GitHubContracts.API {
    public typealias MarketplaceListing = GitHubContracts9.MarketplaceListing
}

extension GitHubContracts.API {
    public typealias Meta = GitHubContracts9.Meta
}

extension GitHubContracts.API {
    public typealias Networks = GitHubContracts9.Networks
}

extension GitHubContracts.API {
    public typealias Notifications = GitHubContracts9.Notifications
}

extension GitHubContracts.API {
    public typealias Octocat = GitHubContracts9.Octocat
}

extension GitHubContracts.API {
    public typealias Organizations = GitHubContracts9.Organizations
}

extension GitHubContracts.API {
    public typealias Orgs = GitHubContracts12.Orgs
}

extension GitHubContracts.API {
    public typealias RateLimit = GitHubContracts9.RateLimit
}

extension GitHubContracts.API {
    public typealias Repos = GitHubContracts12.Repos
}

extension GitHubContracts.API {
    public typealias Repositories = GitHubContracts9.Repositories
}

extension GitHubContracts.API {
    public typealias Search = GitHubContracts9.Search
}

extension GitHubContracts.API {
    public typealias Teams = GitHubContracts9.Teams
}

extension GitHubContracts.API {
    public typealias User = GitHubContracts10.User
}

extension GitHubContracts.API {
    public typealias Users = GitHubContracts10.Users
}

extension GitHubContracts.API {
    public typealias Versions = GitHubContracts11.Versions
}

extension GitHubContracts.API {
    public typealias Zen = GitHubContracts11.Zen
}
