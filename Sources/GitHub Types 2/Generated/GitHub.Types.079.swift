public import Coder
public import GitHub
public import GitHub_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CommunityProfile: Hashable, Sendable, JSON.Coded {
        public var healthPercentage: Int64
        public var files: GitHub.CommunityProfile.Files
        public var description: Swift.String?
        public var documentation: Swift.String?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var contentReportsEnabled: Bool?

        public init(
            healthPercentage: Int64,
            files: GitHub.CommunityProfile.Files,
            description: Swift.String? = nil,
            documentation: Swift.String? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            contentReportsEnabled: Bool? = nil
        ) {
            self.healthPercentage = healthPercentage
            self.files = files
            self.description = description
            self.documentation = documentation
            self.updatedAt = updatedAt
            self.contentReportsEnabled = contentReportsEnabled
        }
    }
}

extension GitHub.CommunityProfile {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Files: Hashable, Sendable, JSON.Coded {
        public var codeOfConduct: GitHub.NullableCodeOfConductSimple?
        public var codeOfConductFile: GitHub.NullableCommunityHealthFile?
        public var license: GitHub.NullableLicenseSimple?
        public var contributing: GitHub.NullableCommunityHealthFile?
        public var readme: GitHub.NullableCommunityHealthFile?
        public var issueTemplate: GitHub.NullableCommunityHealthFile?
        public var pullRequestTemplate: GitHub.NullableCommunityHealthFile?

        public init(
            codeOfConduct: GitHub.NullableCodeOfConductSimple? = nil,
            codeOfConductFile: GitHub.NullableCommunityHealthFile? = nil,
            license: GitHub.NullableLicenseSimple? = nil,
            contributing: GitHub.NullableCommunityHealthFile? = nil,
            readme: GitHub.NullableCommunityHealthFile? = nil,
            issueTemplate: GitHub.NullableCommunityHealthFile? = nil,
            pullRequestTemplate: GitHub.NullableCommunityHealthFile? = nil
        ) {
            self.codeOfConduct = codeOfConduct
            self.codeOfConductFile = codeOfConductFile
            self.license = license
            self.contributing = contributing
            self.readme = readme
            self.issueTemplate = issueTemplate
            self.pullRequestTemplate = pullRequestTemplate
        }
    }
}
