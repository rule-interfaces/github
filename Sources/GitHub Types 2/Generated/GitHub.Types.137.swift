public import GitHub
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RuleSuitePullRequest: Hashable, Sendable, JSON.Coded {
        public var pullRequest: GitHub.RuleSuitePullRequest.PullRequest?

        public init(pullRequest: GitHub.RuleSuitePullRequest.PullRequest? = nil) {
            self.pullRequest = pullRequest
        }
    }
}

extension GitHub.RuleSuitePullRequest.PullRequest.Reviews {
    @Coded(keys: .snake, nulls: .omitted)
    public struct User: Hashable, Sendable, JSON.Coded {
        public var id: Int64?
        public var login: Swift.String?
        public var type: Swift.String?

        public init(id: Int64? = nil, login: Swift.String? = nil, type: Swift.String? = nil) {
            self.id = id
            self.login = login
            self.type = type
        }
    }
}

extension GitHub.RuleSuitePullRequest.PullRequest.ProofOfPresence {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Verifier: Hashable, Sendable, JSON.Coded {
        public var id: Int64?
        public var login: Swift.String?
        public var type: Swift.String?

        public init(id: Int64? = nil, login: Swift.String? = nil, type: Swift.String? = nil) {
            self.id = id
            self.login = login
            self.type = type
        }
    }
}

extension GitHub.RuleSuitePullRequest.PullRequest {
    @Coded(keys: .snake, nulls: .omitted)
    public struct User: Hashable, Sendable, JSON.Coded {
        public var id: Int64?
        public var login: Swift.String?
        public var type: Swift.String?

        public init(id: Int64? = nil, login: Swift.String? = nil, type: Swift.String? = nil) {
            self.id = id
            self.login = login
            self.type = type
        }
    }
}

extension GitHub.RuleSuitePullRequest.PullRequest {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Reviews: Hashable, Sendable, JSON.Coded {
        public var id: Int64?
        public var user: GitHub.RuleSuitePullRequest.PullRequest.Reviews.User?
        public var state: Swift.String?

        public init(id: Int64? = nil, user: GitHub.RuleSuitePullRequest.PullRequest.Reviews.User? = nil, state: Swift.String? = nil) {
            self.id = id
            self.user = user
            self.state = state
        }
    }
}

extension GitHub.RuleSuitePullRequest.PullRequest {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProofOfPresence: Hashable, Sendable, JSON.Coded {
        public var state: Swift.String?
        public var code: Swift.String?
        public var baseSha: Swift.String?
        public var headSha: Swift.String?
        public var requiredLevel: Swift.String?
        public var verifiedLevel: Swift.String?
        public var verifiedAt: Swift.String?
        public var verifier: GitHub.RuleSuitePullRequest.PullRequest.ProofOfPresence.Verifier?

        public init(
            state: Swift.String? = nil,
            code: Swift.String? = nil,
            baseSha: Swift.String? = nil,
            headSha: Swift.String? = nil,
            requiredLevel: Swift.String? = nil,
            verifiedLevel: Swift.String? = nil,
            verifiedAt: Swift.String? = nil,
            verifier: GitHub.RuleSuitePullRequest.PullRequest.ProofOfPresence.Verifier? = nil
        ) {
            self.state = state
            self.code = code
            self.baseSha = baseSha
            self.headSha = headSha
            self.requiredLevel = requiredLevel
            self.verifiedLevel = verifiedLevel
            self.verifiedAt = verifiedAt
            self.verifier = verifier
        }
    }
}

extension GitHub.RuleSuitePullRequest {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PullRequest: Hashable, Sendable, JSON.Coded {
        public var id: Int64?
        public var number: Int64?
        public var user: GitHub.RuleSuitePullRequest.PullRequest.User?
        public var reviews: [GitHub.RuleSuitePullRequest.PullRequest.Reviews]?
        public var proofOfPresence: GitHub.RuleSuitePullRequest.PullRequest.ProofOfPresence?

        public init(
            id: Int64? = nil,
            number: Int64? = nil,
            user: GitHub.RuleSuitePullRequest.PullRequest.User? = nil,
            reviews: [GitHub.RuleSuitePullRequest.PullRequest.Reviews]? = nil,
            proofOfPresence: GitHub.RuleSuitePullRequest.PullRequest.ProofOfPresence? = nil
        ) {
            self.id = id
            self.number = number
            self.user = user
            self.reviews = reviews
            self.proofOfPresence = proofOfPresence
        }
    }
}
