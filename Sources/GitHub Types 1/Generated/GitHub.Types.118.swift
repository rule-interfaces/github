import Coder_Macros
public import GitHub
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DependencyGraphSpdxSbom: Hashable, Sendable, JSON.Coded {
        public var sbom: GitHub.DependencyGraphSpdxSbom.Sbom

        public init(sbom: GitHub.DependencyGraphSpdxSbom.Sbom) {
            self.sbom = sbom
        }
    }
}

extension GitHub.DependencyGraphSpdxSbom.Sbom.Packages {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExternalRefs: Hashable, Sendable, JSON.Coded {
        @Named("referenceCategory")
        public var referenceCategory: Swift.String
        @Named("referenceLocator")
        public var referenceLocator: Swift.String
        @Named("referenceType")
        public var referenceType: Swift.String

        public init(referenceCategory: Swift.String, referenceLocator: Swift.String, referenceType: Swift.String) {
            self.referenceCategory = referenceCategory
            self.referenceLocator = referenceLocator
            self.referenceType = referenceType
        }
    }
}

extension GitHub.DependencyGraphSpdxSbom.Sbom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreationInfo: Hashable, Sendable, JSON.Coded {
        public var created: Swift.String
        public var creators: [Swift.String]

        public init(created: Swift.String, creators: [Swift.String]) {
            self.created = created
            self.creators = creators
        }
    }
}

extension GitHub.DependencyGraphSpdxSbom.Sbom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Packages: Hashable, Sendable, JSON.Coded {
        @Named("SPDXID")
        public var spdxid: Swift.String?
        public var name: Swift.String?
        @Named("versionInfo")
        public var versionInfo: Swift.String?
        @Named("downloadLocation")
        public var downloadLocation: Swift.String?
        @Named("filesAnalyzed")
        public var filesAnalyzed: Bool?
        @Named("licenseConcluded")
        public var licenseConcluded: Swift.String?
        @Named("licenseDeclared")
        public var licenseDeclared: Swift.String?
        public var supplier: Swift.String?
        @Named("copyrightText")
        public var copyrightText: Swift.String?
        @Named("externalRefs")
        public var externalRefs: [GitHub.DependencyGraphSpdxSbom.Sbom.Packages.ExternalRefs]?

        public init(
            spdxid: Swift.String? = nil,
            name: Swift.String? = nil,
            versionInfo: Swift.String? = nil,
            downloadLocation: Swift.String? = nil,
            filesAnalyzed: Bool? = nil,
            licenseConcluded: Swift.String? = nil,
            licenseDeclared: Swift.String? = nil,
            supplier: Swift.String? = nil,
            copyrightText: Swift.String? = nil,
            externalRefs: [GitHub.DependencyGraphSpdxSbom.Sbom.Packages.ExternalRefs]? = nil
        ) {
            self.spdxid = spdxid
            self.name = name
            self.versionInfo = versionInfo
            self.downloadLocation = downloadLocation
            self.filesAnalyzed = filesAnalyzed
            self.licenseConcluded = licenseConcluded
            self.licenseDeclared = licenseDeclared
            self.supplier = supplier
            self.copyrightText = copyrightText
            self.externalRefs = externalRefs
        }
    }
}

extension GitHub.DependencyGraphSpdxSbom.Sbom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Relationships: Hashable, Sendable, JSON.Coded {
        @Named("relationshipType")
        public var relationshipType: Swift.String?
        @Named("spdxElementId")
        public var spdxElementId: Swift.String?
        @Named("relatedSpdxElement")
        public var relatedSpdxElement: Swift.String?

        public init(relationshipType: Swift.String? = nil, spdxElementId: Swift.String? = nil, relatedSpdxElement: Swift.String? = nil) {
            self.relationshipType = relationshipType
            self.spdxElementId = spdxElementId
            self.relatedSpdxElement = relatedSpdxElement
        }
    }
}

extension GitHub.DependencyGraphSpdxSbom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Sbom: Hashable, Sendable, JSON.Coded {
        @Named("SPDXID")
        public var spdxid: Swift.String
        @Named("spdxVersion")
        public var spdxVersion: Swift.String
        @Named("creationInfo")
        public var creationInfo: GitHub.DependencyGraphSpdxSbom.Sbom.CreationInfo
        public var name: Swift.String
        @Named("dataLicense")
        public var dataLicense: Swift.String
        @Named("documentNamespace")
        public var documentNamespace: Swift.String
        public var packages: [GitHub.DependencyGraphSpdxSbom.Sbom.Packages]
        public var comment: Swift.String?
        public var relationships: [GitHub.DependencyGraphSpdxSbom.Sbom.Relationships]?

        public init(
            spdxid: Swift.String,
            spdxVersion: Swift.String,
            creationInfo: GitHub.DependencyGraphSpdxSbom.Sbom.CreationInfo,
            name: Swift.String,
            dataLicense: Swift.String,
            documentNamespace: Swift.String,
            packages: [GitHub.DependencyGraphSpdxSbom.Sbom.Packages],
            comment: Swift.String? = nil,
            relationships: [GitHub.DependencyGraphSpdxSbom.Sbom.Relationships]? = nil
        ) {
            self.spdxid = spdxid
            self.spdxVersion = spdxVersion
            self.creationInfo = creationInfo
            self.name = name
            self.dataLicense = dataLicense
            self.documentNamespace = documentNamespace
            self.packages = packages
            self.comment = comment
            self.relationships = relationships
        }
    }
}
