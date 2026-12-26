public import Coder
public import GitHub
public import GitHub_Types_1
public import GitHub_Types_2
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RepositoryAdvisory: Hashable, Sendable, JSON.Coded {
        public var ghsaId: Swift.String
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var htmlUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var summary: Swift.String
        public var identifiers: [GitHub.RepositoryAdvisory.Identifiers]
        public var state: GitHub.RepositoryAdvisory.State
        public var cveId: Swift.String?
        public var description: Swift.String?
        public var severity: GitHub.RepositoryAdvisory.Severity?
        public var author: GitHub.RepositoryAdvisory.Author?
        public var publisher: GitHub.RepositoryAdvisory.Publisher?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var publishedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var closedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var withdrawnAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var submission: GitHub.RepositoryAdvisory.Submission?
        public var vulnerabilities: [GitHub.RepositoryAdvisoryVulnerability]?
        public var cvss: GitHub.RepositoryAdvisory.Cvss?
        public var cvssSeverities: GitHub.CvssSeverities?
        public var cwes: [GitHub.RepositoryAdvisory.Cwes]?
        public var cweIds: [Swift.String]?
        public var credits: [GitHub.RepositoryAdvisory.Credits]?
        public var creditsDetailed: [GitHub.RepositoryAdvisoryCredit]?
        public var collaboratingUsers: [GitHub.SimpleUser]?
        public var collaboratingTeams: [GitHub.Team]?
        public var privateFork: GitHub.RepositoryAdvisory.PrivateFork?

        public init(
            ghsaId: Swift.String,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            htmlUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            summary: Swift.String,
            identifiers: [GitHub.RepositoryAdvisory.Identifiers],
            state: GitHub.RepositoryAdvisory.State,
            cveId: Swift.String? = nil,
            description: Swift.String? = nil,
            severity: GitHub.RepositoryAdvisory.Severity? = nil,
            author: GitHub.RepositoryAdvisory.Author? = nil,
            publisher: GitHub.RepositoryAdvisory.Publisher? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            publishedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            closedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            withdrawnAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            submission: GitHub.RepositoryAdvisory.Submission? = nil,
            vulnerabilities: [GitHub.RepositoryAdvisoryVulnerability]? = nil,
            cvss: GitHub.RepositoryAdvisory.Cvss? = nil,
            cvssSeverities: GitHub.CvssSeverities? = nil,
            cwes: [GitHub.RepositoryAdvisory.Cwes]? = nil,
            cweIds: [Swift.String]? = nil,
            credits: [GitHub.RepositoryAdvisory.Credits]? = nil,
            creditsDetailed: [GitHub.RepositoryAdvisoryCredit]? = nil,
            collaboratingUsers: [GitHub.SimpleUser]? = nil,
            collaboratingTeams: [GitHub.Team]? = nil,
            privateFork: GitHub.RepositoryAdvisory.PrivateFork? = nil
        ) {
            self.ghsaId = ghsaId
            self.url = url
            self.htmlUrl = htmlUrl
            self.summary = summary
            self.identifiers = identifiers
            self.state = state
            self.cveId = cveId
            self.description = description
            self.severity = severity
            self.author = author
            self.publisher = publisher
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.publishedAt = publishedAt
            self.closedAt = closedAt
            self.withdrawnAt = withdrawnAt
            self.submission = submission
            self.vulnerabilities = vulnerabilities
            self.cvss = cvss
            self.cvssSeverities = cvssSeverities
            self.cwes = cwes
            self.cweIds = cweIds
            self.credits = credits
            self.creditsDetailed = creditsDetailed
            self.collaboratingUsers = collaboratingUsers
            self.collaboratingTeams = collaboratingTeams
            self.privateFork = privateFork
        }
    }
}

extension GitHub.RepositoryAdvisory.Severity {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "critical": .critical
            case "high": .high
            case "medium": .medium
            case "low": .low
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .critical: "critical"
        case .high: "high"
        case .medium: "medium"
        case .low: "low"
        case .other(let value): value
        }
    }
}

extension GitHub.RepositoryAdvisory.Identifiers.TypeValue {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "CVE": .cve
            case "GHSA": .ghsa
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .cve: "CVE"
        case .ghsa: "GHSA"
        case .other(let value): value
        }
    }
}

extension GitHub.RepositoryAdvisory.Identifiers {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cve
        case ghsa
        case other(Swift.String)
    }
}

extension GitHub.RepositoryAdvisory.State {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "published": .published
            case "closed": .closed
            case "withdrawn": .withdrawn
            case "draft": .draft
            case "triage": .triage
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .published: "published"
        case .closed: "closed"
        case .withdrawn: "withdrawn"
        case .draft: "draft"
        case .triage: "triage"
        case .other(let value): value
        }
    }
}

extension GitHub.RepositoryAdvisory.Credits.TypeValue {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "analyst": .analyst
            case "finder": .finder
            case "reporter": .reporter
            case "coordinator": .coordinator
            case "remediation_developer": .remediationDeveloper
            case "remediation_reviewer": .remediationReviewer
            case "remediation_verifier": .remediationVerifier
            case "tool": .tool
            case "sponsor": .sponsor
            case "other": .other
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .analyst: "analyst"
        case .finder: "finder"
        case .reporter: "reporter"
        case .coordinator: "coordinator"
        case .remediationDeveloper: "remediation_developer"
        case .remediationReviewer: "remediation_reviewer"
        case .remediationVerifier: "remediation_verifier"
        case .tool: "tool"
        case .sponsor: "sponsor"
        case .other: "other"
        case .otherValue(let value): value
        }
    }
}

extension GitHub.RepositoryAdvisory.Credits {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case analyst
        case finder
        case reporter
        case coordinator
        case remediationDeveloper
        case remediationReviewer
        case remediationVerifier
        case tool
        case sponsor
        case other
        case otherValue(Swift.String)
    }
}

extension GitHub.RepositoryAdvisory {
    public enum Severity: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case critical
        case high
        case medium
        case low
        case other(Swift.String)
    }
}

extension GitHub.RepositoryAdvisory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Author: Hashable, Sendable, JSON.Coded {
        public var login: Swift.String
        public var id: Int64
        public var nodeId: Swift.String
        public var avatarUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var htmlUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var followersUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var followingUrl: Swift.String
        public var gistsUrl: Swift.String
        public var starredUrl: Swift.String
        public var subscriptionsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var organizationsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var reposUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var eventsUrl: Swift.String
        public var receivedEventsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var type: Swift.String
        public var siteAdmin: Bool
        public var name: Swift.String?
        public var email: Swift.String?
        public var gravatarId: Swift.String?
        public var starredAt: Swift.String?
        public var userViewType: Swift.String?

        public init(
            login: Swift.String,
            id: Int64,
            nodeId: Swift.String,
            avatarUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            htmlUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            followersUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            followingUrl: Swift.String,
            gistsUrl: Swift.String,
            starredUrl: Swift.String,
            subscriptionsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            organizationsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            reposUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            eventsUrl: Swift.String,
            receivedEventsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            type: Swift.String,
            siteAdmin: Bool,
            name: Swift.String? = nil,
            email: Swift.String? = nil,
            gravatarId: Swift.String? = nil,
            starredAt: Swift.String? = nil,
            userViewType: Swift.String? = nil
        ) {
            self.login = login
            self.id = id
            self.nodeId = nodeId
            self.avatarUrl = avatarUrl
            self.url = url
            self.htmlUrl = htmlUrl
            self.followersUrl = followersUrl
            self.followingUrl = followingUrl
            self.gistsUrl = gistsUrl
            self.starredUrl = starredUrl
            self.subscriptionsUrl = subscriptionsUrl
            self.organizationsUrl = organizationsUrl
            self.reposUrl = reposUrl
            self.eventsUrl = eventsUrl
            self.receivedEventsUrl = receivedEventsUrl
            self.type = type
            self.siteAdmin = siteAdmin
            self.name = name
            self.email = email
            self.gravatarId = gravatarId
            self.starredAt = starredAt
            self.userViewType = userViewType
        }
    }
}

extension GitHub.RepositoryAdvisory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Publisher: Hashable, Sendable, JSON.Coded {
        public var login: Swift.String
        public var id: Int64
        public var nodeId: Swift.String
        public var avatarUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var htmlUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var followersUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var followingUrl: Swift.String
        public var gistsUrl: Swift.String
        public var starredUrl: Swift.String
        public var subscriptionsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var organizationsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var reposUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var eventsUrl: Swift.String
        public var receivedEventsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var type: Swift.String
        public var siteAdmin: Bool
        public var name: Swift.String?
        public var email: Swift.String?
        public var gravatarId: Swift.String?
        public var starredAt: Swift.String?
        public var userViewType: Swift.String?

        public init(
            login: Swift.String,
            id: Int64,
            nodeId: Swift.String,
            avatarUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            htmlUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            followersUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            followingUrl: Swift.String,
            gistsUrl: Swift.String,
            starredUrl: Swift.String,
            subscriptionsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            organizationsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            reposUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            eventsUrl: Swift.String,
            receivedEventsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            type: Swift.String,
            siteAdmin: Bool,
            name: Swift.String? = nil,
            email: Swift.String? = nil,
            gravatarId: Swift.String? = nil,
            starredAt: Swift.String? = nil,
            userViewType: Swift.String? = nil
        ) {
            self.login = login
            self.id = id
            self.nodeId = nodeId
            self.avatarUrl = avatarUrl
            self.url = url
            self.htmlUrl = htmlUrl
            self.followersUrl = followersUrl
            self.followingUrl = followingUrl
            self.gistsUrl = gistsUrl
            self.starredUrl = starredUrl
            self.subscriptionsUrl = subscriptionsUrl
            self.organizationsUrl = organizationsUrl
            self.reposUrl = reposUrl
            self.eventsUrl = eventsUrl
            self.receivedEventsUrl = receivedEventsUrl
            self.type = type
            self.siteAdmin = siteAdmin
            self.name = name
            self.email = email
            self.gravatarId = gravatarId
            self.starredAt = starredAt
            self.userViewType = userViewType
        }
    }
}

extension GitHub.RepositoryAdvisory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Identifiers: Hashable, Sendable, JSON.Coded {
        public var type: GitHub.RepositoryAdvisory.Identifiers.TypeValue
        public var value: Swift.String

        public init(type: GitHub.RepositoryAdvisory.Identifiers.TypeValue, value: Swift.String) {
            self.type = type
            self.value = value
        }
    }
}

extension GitHub.RepositoryAdvisory {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case published
        case closed
        case withdrawn
        case draft
        case triage
        case other(Swift.String)
    }
}

extension GitHub.RepositoryAdvisory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Submission: Hashable, Sendable, JSON.Coded {
        public var accepted: Bool

        public init(accepted: Bool) {
            self.accepted = accepted
        }
    }
}

extension GitHub.RepositoryAdvisory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Cvss: Hashable, Sendable, JSON.Coded {
        public var vectorString: Swift.String?
        public var score: Double?

        public init(vectorString: Swift.String? = nil, score: Double? = nil) {
            self.vectorString = vectorString
            self.score = score
        }
    }
}

extension GitHub.RepositoryAdvisory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Cwes: Hashable, Sendable, JSON.Coded {
        public var cweId: Swift.String
        public var name: Swift.String

        public init(cweId: Swift.String, name: Swift.String) {
            self.cweId = cweId
            self.name = name
        }
    }
}

extension GitHub.RepositoryAdvisory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Credits: Hashable, Sendable, JSON.Coded {
        public var login: Swift.String?
        public var type: GitHub.RepositoryAdvisory.Credits.TypeValue?

        public init(login: Swift.String? = nil, type: GitHub.RepositoryAdvisory.Credits.TypeValue? = nil) {
            self.login = login
            self.type = type
        }
    }
}

extension GitHub.RepositoryAdvisory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PrivateFork: Hashable, Sendable, JSON.Coded {
        public var id: Int64
        public var nodeId: Swift.String
        public var name: Swift.String
        public var fullName: Swift.String
        public var owner: GitHub.SimpleUser
        public var `private`: Bool
        public var htmlUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var fork: Bool
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var archiveUrl: Swift.String
        public var assigneesUrl: Swift.String
        public var blobsUrl: Swift.String
        public var branchesUrl: Swift.String
        public var collaboratorsUrl: Swift.String
        public var commentsUrl: Swift.String
        public var commitsUrl: Swift.String
        public var compareUrl: Swift.String
        public var contentsUrl: Swift.String
        public var contributorsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var deploymentsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var downloadsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var eventsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var forksUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var gitCommitsUrl: Swift.String
        public var gitRefsUrl: Swift.String
        public var gitTagsUrl: Swift.String
        public var issueCommentUrl: Swift.String
        public var issueEventsUrl: Swift.String
        public var issuesUrl: Swift.String
        public var keysUrl: Swift.String
        public var labelsUrl: Swift.String
        public var languagesUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var mergesUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var milestonesUrl: Swift.String
        public var notificationsUrl: Swift.String
        public var pullsUrl: Swift.String
        public var releasesUrl: Swift.String
        public var stargazersUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var statusesUrl: Swift.String
        public var subscribersUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var subscriptionUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var tagsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var teamsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var treesUrl: Swift.String
        public var hooksUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var description: Swift.String?

        public init(
            id: Int64,
            nodeId: Swift.String,
            name: Swift.String,
            fullName: Swift.String,
            owner: GitHub.SimpleUser,
            private: Bool,
            htmlUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            fork: Bool,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            archiveUrl: Swift.String,
            assigneesUrl: Swift.String,
            blobsUrl: Swift.String,
            branchesUrl: Swift.String,
            collaboratorsUrl: Swift.String,
            commentsUrl: Swift.String,
            commitsUrl: Swift.String,
            compareUrl: Swift.String,
            contentsUrl: Swift.String,
            contributorsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            deploymentsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            downloadsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            eventsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            forksUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            gitCommitsUrl: Swift.String,
            gitRefsUrl: Swift.String,
            gitTagsUrl: Swift.String,
            issueCommentUrl: Swift.String,
            issueEventsUrl: Swift.String,
            issuesUrl: Swift.String,
            keysUrl: Swift.String,
            labelsUrl: Swift.String,
            languagesUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            mergesUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            milestonesUrl: Swift.String,
            notificationsUrl: Swift.String,
            pullsUrl: Swift.String,
            releasesUrl: Swift.String,
            stargazersUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            statusesUrl: Swift.String,
            subscribersUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            subscriptionUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            tagsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            teamsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            treesUrl: Swift.String,
            hooksUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            description: Swift.String? = nil
        ) {
            self.id = id
            self.nodeId = nodeId
            self.name = name
            self.fullName = fullName
            self.owner = owner
            self.`private` = `private`
            self.htmlUrl = htmlUrl
            self.fork = fork
            self.url = url
            self.archiveUrl = archiveUrl
            self.assigneesUrl = assigneesUrl
            self.blobsUrl = blobsUrl
            self.branchesUrl = branchesUrl
            self.collaboratorsUrl = collaboratorsUrl
            self.commentsUrl = commentsUrl
            self.commitsUrl = commitsUrl
            self.compareUrl = compareUrl
            self.contentsUrl = contentsUrl
            self.contributorsUrl = contributorsUrl
            self.deploymentsUrl = deploymentsUrl
            self.downloadsUrl = downloadsUrl
            self.eventsUrl = eventsUrl
            self.forksUrl = forksUrl
            self.gitCommitsUrl = gitCommitsUrl
            self.gitRefsUrl = gitRefsUrl
            self.gitTagsUrl = gitTagsUrl
            self.issueCommentUrl = issueCommentUrl
            self.issueEventsUrl = issueEventsUrl
            self.issuesUrl = issuesUrl
            self.keysUrl = keysUrl
            self.labelsUrl = labelsUrl
            self.languagesUrl = languagesUrl
            self.mergesUrl = mergesUrl
            self.milestonesUrl = milestonesUrl
            self.notificationsUrl = notificationsUrl
            self.pullsUrl = pullsUrl
            self.releasesUrl = releasesUrl
            self.stargazersUrl = stargazersUrl
            self.statusesUrl = statusesUrl
            self.subscribersUrl = subscribersUrl
            self.subscriptionUrl = subscriptionUrl
            self.tagsUrl = tagsUrl
            self.teamsUrl = teamsUrl
            self.treesUrl = treesUrl
            self.hooksUrl = hooksUrl
            self.description = description
        }
    }
}
