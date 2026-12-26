public import Coder
public import GitHub
public import IETF_RFC_6570
public import JSON
import JSON_IETF_RFC_6570
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Root: Hashable, Sendable, JSON.Coded {
        public var currentUserUrl: Coder::Coder.Text<IETF.RFC.`6570`.Template>
        public var currentUserAuthorizationsHtmlUrl: Coder::Coder.Text<IETF.RFC.`6570`.Template>
        public var authorizationsUrl: Coder::Coder.Text<IETF.RFC.`6570`.Template>
        public var codeSearchUrl: Coder::Coder.Text<IETF.RFC.`6570`.Template>
        public var commitSearchUrl: Coder::Coder.Text<IETF.RFC.`6570`.Template>
        public var emailsUrl: Coder::Coder.Text<IETF.RFC.`6570`.Template>
        public var emojisUrl: Coder::Coder.Text<IETF.RFC.`6570`.Template>
        public var eventsUrl: Coder::Coder.Text<IETF.RFC.`6570`.Template>
        public var feedsUrl: Coder::Coder.Text<IETF.RFC.`6570`.Template>
        public var followersUrl: Coder::Coder.Text<IETF.RFC.`6570`.Template>
        public var followingUrl: Coder::Coder.Text<IETF.RFC.`6570`.Template>
        public var gistsUrl: Coder::Coder.Text<IETF.RFC.`6570`.Template>
        public var issueSearchUrl: Coder::Coder.Text<IETF.RFC.`6570`.Template>
        public var issuesUrl: Coder::Coder.Text<IETF.RFC.`6570`.Template>
        public var keysUrl: Coder::Coder.Text<IETF.RFC.`6570`.Template>
        public var labelSearchUrl: Coder::Coder.Text<IETF.RFC.`6570`.Template>
        public var notificationsUrl: Coder::Coder.Text<IETF.RFC.`6570`.Template>
        public var organizationUrl: Coder::Coder.Text<IETF.RFC.`6570`.Template>
        public var organizationRepositoriesUrl: Coder::Coder.Text<IETF.RFC.`6570`.Template>
        public var organizationTeamsUrl: Coder::Coder.Text<IETF.RFC.`6570`.Template>
        public var publicGistsUrl: Coder::Coder.Text<IETF.RFC.`6570`.Template>
        public var rateLimitUrl: Coder::Coder.Text<IETF.RFC.`6570`.Template>
        public var repositoryUrl: Coder::Coder.Text<IETF.RFC.`6570`.Template>
        public var repositorySearchUrl: Coder::Coder.Text<IETF.RFC.`6570`.Template>
        public var currentUserRepositoriesUrl: Coder::Coder.Text<IETF.RFC.`6570`.Template>
        public var starredUrl: Coder::Coder.Text<IETF.RFC.`6570`.Template>
        public var starredGistsUrl: Coder::Coder.Text<IETF.RFC.`6570`.Template>
        public var userUrl: Coder::Coder.Text<IETF.RFC.`6570`.Template>
        public var userOrganizationsUrl: Coder::Coder.Text<IETF.RFC.`6570`.Template>
        public var userRepositoriesUrl: Coder::Coder.Text<IETF.RFC.`6570`.Template>
        public var userSearchUrl: Coder::Coder.Text<IETF.RFC.`6570`.Template>
        public var hubUrl: Coder::Coder.Text<IETF.RFC.`6570`.Template>?
        public var topicSearchUrl: Coder::Coder.Text<IETF.RFC.`6570`.Template>?

        public init(
            currentUserUrl: Coder::Coder.Text<IETF.RFC.`6570`.Template>,
            currentUserAuthorizationsHtmlUrl: Coder::Coder.Text<IETF.RFC.`6570`.Template>,
            authorizationsUrl: Coder::Coder.Text<IETF.RFC.`6570`.Template>,
            codeSearchUrl: Coder::Coder.Text<IETF.RFC.`6570`.Template>,
            commitSearchUrl: Coder::Coder.Text<IETF.RFC.`6570`.Template>,
            emailsUrl: Coder::Coder.Text<IETF.RFC.`6570`.Template>,
            emojisUrl: Coder::Coder.Text<IETF.RFC.`6570`.Template>,
            eventsUrl: Coder::Coder.Text<IETF.RFC.`6570`.Template>,
            feedsUrl: Coder::Coder.Text<IETF.RFC.`6570`.Template>,
            followersUrl: Coder::Coder.Text<IETF.RFC.`6570`.Template>,
            followingUrl: Coder::Coder.Text<IETF.RFC.`6570`.Template>,
            gistsUrl: Coder::Coder.Text<IETF.RFC.`6570`.Template>,
            issueSearchUrl: Coder::Coder.Text<IETF.RFC.`6570`.Template>,
            issuesUrl: Coder::Coder.Text<IETF.RFC.`6570`.Template>,
            keysUrl: Coder::Coder.Text<IETF.RFC.`6570`.Template>,
            labelSearchUrl: Coder::Coder.Text<IETF.RFC.`6570`.Template>,
            notificationsUrl: Coder::Coder.Text<IETF.RFC.`6570`.Template>,
            organizationUrl: Coder::Coder.Text<IETF.RFC.`6570`.Template>,
            organizationRepositoriesUrl: Coder::Coder.Text<IETF.RFC.`6570`.Template>,
            organizationTeamsUrl: Coder::Coder.Text<IETF.RFC.`6570`.Template>,
            publicGistsUrl: Coder::Coder.Text<IETF.RFC.`6570`.Template>,
            rateLimitUrl: Coder::Coder.Text<IETF.RFC.`6570`.Template>,
            repositoryUrl: Coder::Coder.Text<IETF.RFC.`6570`.Template>,
            repositorySearchUrl: Coder::Coder.Text<IETF.RFC.`6570`.Template>,
            currentUserRepositoriesUrl: Coder::Coder.Text<IETF.RFC.`6570`.Template>,
            starredUrl: Coder::Coder.Text<IETF.RFC.`6570`.Template>,
            starredGistsUrl: Coder::Coder.Text<IETF.RFC.`6570`.Template>,
            userUrl: Coder::Coder.Text<IETF.RFC.`6570`.Template>,
            userOrganizationsUrl: Coder::Coder.Text<IETF.RFC.`6570`.Template>,
            userRepositoriesUrl: Coder::Coder.Text<IETF.RFC.`6570`.Template>,
            userSearchUrl: Coder::Coder.Text<IETF.RFC.`6570`.Template>,
            hubUrl: Coder::Coder.Text<IETF.RFC.`6570`.Template>? = nil,
            topicSearchUrl: Coder::Coder.Text<IETF.RFC.`6570`.Template>? = nil
        ) {
            self.currentUserUrl = currentUserUrl
            self.currentUserAuthorizationsHtmlUrl = currentUserAuthorizationsHtmlUrl
            self.authorizationsUrl = authorizationsUrl
            self.codeSearchUrl = codeSearchUrl
            self.commitSearchUrl = commitSearchUrl
            self.emailsUrl = emailsUrl
            self.emojisUrl = emojisUrl
            self.eventsUrl = eventsUrl
            self.feedsUrl = feedsUrl
            self.followersUrl = followersUrl
            self.followingUrl = followingUrl
            self.gistsUrl = gistsUrl
            self.issueSearchUrl = issueSearchUrl
            self.issuesUrl = issuesUrl
            self.keysUrl = keysUrl
            self.labelSearchUrl = labelSearchUrl
            self.notificationsUrl = notificationsUrl
            self.organizationUrl = organizationUrl
            self.organizationRepositoriesUrl = organizationRepositoriesUrl
            self.organizationTeamsUrl = organizationTeamsUrl
            self.publicGistsUrl = publicGistsUrl
            self.rateLimitUrl = rateLimitUrl
            self.repositoryUrl = repositoryUrl
            self.repositorySearchUrl = repositorySearchUrl
            self.currentUserRepositoriesUrl = currentUserRepositoriesUrl
            self.starredUrl = starredUrl
            self.starredGistsUrl = starredGistsUrl
            self.userUrl = userUrl
            self.userOrganizationsUrl = userOrganizationsUrl
            self.userRepositoriesUrl = userRepositoriesUrl
            self.userSearchUrl = userSearchUrl
            self.hubUrl = hubUrl
            self.topicSearchUrl = topicSearchUrl
        }
    }
}
