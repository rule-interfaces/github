public import Coder
import Coder_Macros
public import GitHub
public import GitHub_Types_1
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Feed: Hashable, Sendable, JSON.Coded {
        public var timelineUrl: Swift.String
        public var userUrl: Swift.String
        @Named("_links")
        public var links: GitHub.Feed.Links
        public var currentUserPublicUrl: Swift.String?
        public var currentUserUrl: Swift.String?
        public var currentUserActorUrl: Swift.String?
        public var currentUserOrganizationUrl: Swift.String?
        public var currentUserOrganizationUrls: [Coder::Coder.Text<IETF.RFC.`3986`.URI>]?
        public var securityAdvisoriesUrl: Swift.String?
        public var repositoryDiscussionsUrl: Swift.String?
        public var repositoryDiscussionsCategoryUrl: Swift.String?

        public init(
            timelineUrl: Swift.String,
            userUrl: Swift.String,
            links: GitHub.Feed.Links,
            currentUserPublicUrl: Swift.String? = nil,
            currentUserUrl: Swift.String? = nil,
            currentUserActorUrl: Swift.String? = nil,
            currentUserOrganizationUrl: Swift.String? = nil,
            currentUserOrganizationUrls: [Coder::Coder.Text<IETF.RFC.`3986`.URI>]? = nil,
            securityAdvisoriesUrl: Swift.String? = nil,
            repositoryDiscussionsUrl: Swift.String? = nil,
            repositoryDiscussionsCategoryUrl: Swift.String? = nil
        ) {
            self.timelineUrl = timelineUrl
            self.userUrl = userUrl
            self.links = links
            self.currentUserPublicUrl = currentUserPublicUrl
            self.currentUserUrl = currentUserUrl
            self.currentUserActorUrl = currentUserActorUrl
            self.currentUserOrganizationUrl = currentUserOrganizationUrl
            self.currentUserOrganizationUrls = currentUserOrganizationUrls
            self.securityAdvisoriesUrl = securityAdvisoriesUrl
            self.repositoryDiscussionsUrl = repositoryDiscussionsUrl
            self.repositoryDiscussionsCategoryUrl = repositoryDiscussionsCategoryUrl
        }
    }
}

extension GitHub.Feed {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var timeline: GitHub.LinkWithType
        public var user: GitHub.LinkWithType
        public var securityAdvisories: GitHub.LinkWithType?
        public var currentUser: GitHub.LinkWithType?
        public var currentUserPublic: GitHub.LinkWithType?
        public var currentUserActor: GitHub.LinkWithType?
        public var currentUserOrganization: GitHub.LinkWithType?
        public var currentUserOrganizations: [GitHub.LinkWithType]?
        public var repositoryDiscussions: GitHub.LinkWithType?
        public var repositoryDiscussionsCategory: GitHub.LinkWithType?

        public init(
            timeline: GitHub.LinkWithType,
            user: GitHub.LinkWithType,
            securityAdvisories: GitHub.LinkWithType? = nil,
            currentUser: GitHub.LinkWithType? = nil,
            currentUserPublic: GitHub.LinkWithType? = nil,
            currentUserActor: GitHub.LinkWithType? = nil,
            currentUserOrganization: GitHub.LinkWithType? = nil,
            currentUserOrganizations: [GitHub.LinkWithType]? = nil,
            repositoryDiscussions: GitHub.LinkWithType? = nil,
            repositoryDiscussionsCategory: GitHub.LinkWithType? = nil
        ) {
            self.timeline = timeline
            self.user = user
            self.securityAdvisories = securityAdvisories
            self.currentUser = currentUser
            self.currentUserPublic = currentUserPublic
            self.currentUserActor = currentUserActor
            self.currentUserOrganization = currentUserOrganization
            self.currentUserOrganizations = currentUserOrganizations
            self.repositoryDiscussions = repositoryDiscussions
            self.repositoryDiscussionsCategory = repositoryDiscussionsCategory
        }
    }
}
