public import Coder
public import GitHub
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GpgKey: Hashable, Sendable, JSON.Coded {
        public var id: Int64
        public var keyId: Swift.String
        public var publicKey: Swift.String
        public var emails: [GitHub.GpgKey.Emails]
        public var subkeys: [GitHub.GpgKey.Subkeys]
        public var canSign: Bool
        public var canEncryptComms: Bool
        public var canEncryptStorage: Bool
        public var canCertify: Bool
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var revoked: Bool
        public var name: Swift.String?
        public var primaryKeyId: Int64?
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var rawKey: Swift.String?

        public init(
            id: Int64,
            keyId: Swift.String,
            publicKey: Swift.String,
            emails: [GitHub.GpgKey.Emails],
            subkeys: [GitHub.GpgKey.Subkeys],
            canSign: Bool,
            canEncryptComms: Bool,
            canEncryptStorage: Bool,
            canCertify: Bool,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            revoked: Bool,
            name: Swift.String? = nil,
            primaryKeyId: Int64? = nil,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            rawKey: Swift.String? = nil
        ) {
            self.id = id
            self.keyId = keyId
            self.publicKey = publicKey
            self.emails = emails
            self.subkeys = subkeys
            self.canSign = canSign
            self.canEncryptComms = canEncryptComms
            self.canEncryptStorage = canEncryptStorage
            self.canCertify = canCertify
            self.createdAt = createdAt
            self.revoked = revoked
            self.name = name
            self.primaryKeyId = primaryKeyId
            self.expiresAt = expiresAt
            self.rawKey = rawKey
        }
    }
}

extension GitHub.GpgKey.Subkeys {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Emails: Hashable, Sendable, JSON.Coded {
        public var email: Swift.String?
        public var verified: Bool?

        public init(email: Swift.String? = nil, verified: Bool? = nil) {
            self.email = email
            self.verified = verified
        }
    }
}

extension GitHub.GpgKey {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Emails: Hashable, Sendable, JSON.Coded {
        public var email: Swift.String?
        public var verified: Bool?

        public init(email: Swift.String? = nil, verified: Bool? = nil) {
            self.email = email
            self.verified = verified
        }
    }
}

extension GitHub.GpgKey {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Subkeys: Hashable, Sendable, JSON.Coded {
        public var id: Int64?
        public var primaryKeyId: Int64?
        public var keyId: Swift.String?
        public var publicKey: Swift.String?
        public var emails: [GitHub.GpgKey.Subkeys.Emails]?
        public var subkeys: [JSON]?
        public var canSign: Bool?
        public var canEncryptComms: Bool?
        public var canEncryptStorage: Bool?
        public var canCertify: Bool?
        public var createdAt: Swift.String?
        public var expiresAt: Swift.String?
        public var rawKey: Swift.String?
        public var revoked: Bool?

        public init(
            id: Int64? = nil,
            primaryKeyId: Int64? = nil,
            keyId: Swift.String? = nil,
            publicKey: Swift.String? = nil,
            emails: [GitHub.GpgKey.Subkeys.Emails]? = nil,
            subkeys: [JSON]? = nil,
            canSign: Bool? = nil,
            canEncryptComms: Bool? = nil,
            canEncryptStorage: Bool? = nil,
            canCertify: Bool? = nil,
            createdAt: Swift.String? = nil,
            expiresAt: Swift.String? = nil,
            rawKey: Swift.String? = nil,
            revoked: Bool? = nil
        ) {
            self.id = id
            self.primaryKeyId = primaryKeyId
            self.keyId = keyId
            self.publicKey = publicKey
            self.emails = emails
            self.subkeys = subkeys
            self.canSign = canSign
            self.canEncryptComms = canEncryptComms
            self.canEncryptStorage = canEncryptStorage
            self.canCertify = canCertify
            self.createdAt = createdAt
            self.expiresAt = expiresAt
            self.rawKey = rawKey
            self.revoked = revoked
        }
    }
}
