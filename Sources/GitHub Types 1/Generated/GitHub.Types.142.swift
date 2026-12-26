public import GitHub
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PagesHealthCheck: Hashable, Sendable, JSON.Coded {
        public var domain: GitHub.PagesHealthCheck.Domain?
        public var altDomain: GitHub.PagesHealthCheck.AltDomain?

        public init(domain: GitHub.PagesHealthCheck.Domain? = nil, altDomain: GitHub.PagesHealthCheck.AltDomain? = nil) {
            self.domain = domain
            self.altDomain = altDomain
        }
    }
}

extension GitHub.PagesHealthCheck {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Domain: Hashable, Sendable, JSON.Coded {
        public var host: Swift.String?
        public var uri: Swift.String?
        public var nameservers: Swift.String?
        public var dnsResolves: Bool?
        public var isProxied: Bool?
        public var isCloudflareIp: Bool?
        public var isFastlyIp: Bool?
        public var isOldIpAddress: Bool?
        public var isARecord: Bool?
        public var hasCnameRecord: Bool?
        public var hasMxRecordsPresent: Bool?
        public var isValidDomain: Bool?
        public var isApexDomain: Bool?
        public var shouldBeARecord: Bool?
        public var isCnameToGithubUserDomain: Bool?
        public var isCnameToPagesDotGithubDotCom: Bool?
        public var isCnameToFastly: Bool?
        public var isPointedToGithubPagesIp: Bool?
        public var isNonGithubPagesIpPresent: Bool?
        public var isPagesDomain: Bool?
        public var isServedByPages: Bool?
        public var isValid: Bool?
        public var reason: Swift.String?
        public var respondsToHttps: Bool?
        public var enforcesHttps: Bool?
        public var httpsError: Swift.String?
        public var isHttpsEligible: Bool?
        public var caaError: Swift.String?

        public init(
            host: Swift.String? = nil,
            uri: Swift.String? = nil,
            nameservers: Swift.String? = nil,
            dnsResolves: Bool? = nil,
            isProxied: Bool? = nil,
            isCloudflareIp: Bool? = nil,
            isFastlyIp: Bool? = nil,
            isOldIpAddress: Bool? = nil,
            isARecord: Bool? = nil,
            hasCnameRecord: Bool? = nil,
            hasMxRecordsPresent: Bool? = nil,
            isValidDomain: Bool? = nil,
            isApexDomain: Bool? = nil,
            shouldBeARecord: Bool? = nil,
            isCnameToGithubUserDomain: Bool? = nil,
            isCnameToPagesDotGithubDotCom: Bool? = nil,
            isCnameToFastly: Bool? = nil,
            isPointedToGithubPagesIp: Bool? = nil,
            isNonGithubPagesIpPresent: Bool? = nil,
            isPagesDomain: Bool? = nil,
            isServedByPages: Bool? = nil,
            isValid: Bool? = nil,
            reason: Swift.String? = nil,
            respondsToHttps: Bool? = nil,
            enforcesHttps: Bool? = nil,
            httpsError: Swift.String? = nil,
            isHttpsEligible: Bool? = nil,
            caaError: Swift.String? = nil
        ) {
            self.host = host
            self.uri = uri
            self.nameservers = nameservers
            self.dnsResolves = dnsResolves
            self.isProxied = isProxied
            self.isCloudflareIp = isCloudflareIp
            self.isFastlyIp = isFastlyIp
            self.isOldIpAddress = isOldIpAddress
            self.isARecord = isARecord
            self.hasCnameRecord = hasCnameRecord
            self.hasMxRecordsPresent = hasMxRecordsPresent
            self.isValidDomain = isValidDomain
            self.isApexDomain = isApexDomain
            self.shouldBeARecord = shouldBeARecord
            self.isCnameToGithubUserDomain = isCnameToGithubUserDomain
            self.isCnameToPagesDotGithubDotCom = isCnameToPagesDotGithubDotCom
            self.isCnameToFastly = isCnameToFastly
            self.isPointedToGithubPagesIp = isPointedToGithubPagesIp
            self.isNonGithubPagesIpPresent = isNonGithubPagesIpPresent
            self.isPagesDomain = isPagesDomain
            self.isServedByPages = isServedByPages
            self.isValid = isValid
            self.reason = reason
            self.respondsToHttps = respondsToHttps
            self.enforcesHttps = enforcesHttps
            self.httpsError = httpsError
            self.isHttpsEligible = isHttpsEligible
            self.caaError = caaError
        }
    }
}

extension GitHub.PagesHealthCheck {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AltDomain: Hashable, Sendable, JSON.Coded {
        public var host: Swift.String?
        public var uri: Swift.String?
        public var nameservers: Swift.String?
        public var dnsResolves: Bool?
        public var isProxied: Bool?
        public var isCloudflareIp: Bool?
        public var isFastlyIp: Bool?
        public var isOldIpAddress: Bool?
        public var isARecord: Bool?
        public var hasCnameRecord: Bool?
        public var hasMxRecordsPresent: Bool?
        public var isValidDomain: Bool?
        public var isApexDomain: Bool?
        public var shouldBeARecord: Bool?
        public var isCnameToGithubUserDomain: Bool?
        public var isCnameToPagesDotGithubDotCom: Bool?
        public var isCnameToFastly: Bool?
        public var isPointedToGithubPagesIp: Bool?
        public var isNonGithubPagesIpPresent: Bool?
        public var isPagesDomain: Bool?
        public var isServedByPages: Bool?
        public var isValid: Bool?
        public var reason: Swift.String?
        public var respondsToHttps: Bool?
        public var enforcesHttps: Bool?
        public var httpsError: Swift.String?
        public var isHttpsEligible: Bool?
        public var caaError: Swift.String?

        public init(
            host: Swift.String? = nil,
            uri: Swift.String? = nil,
            nameservers: Swift.String? = nil,
            dnsResolves: Bool? = nil,
            isProxied: Bool? = nil,
            isCloudflareIp: Bool? = nil,
            isFastlyIp: Bool? = nil,
            isOldIpAddress: Bool? = nil,
            isARecord: Bool? = nil,
            hasCnameRecord: Bool? = nil,
            hasMxRecordsPresent: Bool? = nil,
            isValidDomain: Bool? = nil,
            isApexDomain: Bool? = nil,
            shouldBeARecord: Bool? = nil,
            isCnameToGithubUserDomain: Bool? = nil,
            isCnameToPagesDotGithubDotCom: Bool? = nil,
            isCnameToFastly: Bool? = nil,
            isPointedToGithubPagesIp: Bool? = nil,
            isNonGithubPagesIpPresent: Bool? = nil,
            isPagesDomain: Bool? = nil,
            isServedByPages: Bool? = nil,
            isValid: Bool? = nil,
            reason: Swift.String? = nil,
            respondsToHttps: Bool? = nil,
            enforcesHttps: Bool? = nil,
            httpsError: Swift.String? = nil,
            isHttpsEligible: Bool? = nil,
            caaError: Swift.String? = nil
        ) {
            self.host = host
            self.uri = uri
            self.nameservers = nameservers
            self.dnsResolves = dnsResolves
            self.isProxied = isProxied
            self.isCloudflareIp = isCloudflareIp
            self.isFastlyIp = isFastlyIp
            self.isOldIpAddress = isOldIpAddress
            self.isARecord = isARecord
            self.hasCnameRecord = hasCnameRecord
            self.hasMxRecordsPresent = hasMxRecordsPresent
            self.isValidDomain = isValidDomain
            self.isApexDomain = isApexDomain
            self.shouldBeARecord = shouldBeARecord
            self.isCnameToGithubUserDomain = isCnameToGithubUserDomain
            self.isCnameToPagesDotGithubDotCom = isCnameToPagesDotGithubDotCom
            self.isCnameToFastly = isCnameToFastly
            self.isPointedToGithubPagesIp = isPointedToGithubPagesIp
            self.isNonGithubPagesIpPresent = isNonGithubPagesIpPresent
            self.isPagesDomain = isPagesDomain
            self.isServedByPages = isServedByPages
            self.isValid = isValid
            self.reason = reason
            self.respondsToHttps = respondsToHttps
            self.enforcesHttps = enforcesHttps
            self.httpsError = httpsError
            self.isHttpsEligible = isHttpsEligible
            self.caaError = caaError
        }
    }
}
