public import Coder
public import GitHub
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NullableSimpleRepository: Hashable, Sendable, JSON.Coded {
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
