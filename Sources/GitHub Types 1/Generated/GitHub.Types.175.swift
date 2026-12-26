public import GitHub
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CvssSeverities: Hashable, Sendable, JSON.Coded {
        public var cvssV3: GitHub.CvssSeverities.CvssV3?
        public var cvssV4: GitHub.CvssSeverities.CvssV4?

        public init(cvssV3: GitHub.CvssSeverities.CvssV3? = nil, cvssV4: GitHub.CvssSeverities.CvssV4? = nil) {
            self.cvssV3 = cvssV3
            self.cvssV4 = cvssV4
        }
    }
}

extension GitHub.CvssSeverities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CvssV3: Hashable, Sendable, JSON.Coded {
        public var vectorString: Swift.String?
        public var score: Double?

        public init(vectorString: Swift.String? = nil, score: Double? = nil) {
            self.vectorString = vectorString
            self.score = score
        }
    }
}

extension GitHub.CvssSeverities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CvssV4: Hashable, Sendable, JSON.Coded {
        public var vectorString: Swift.String?
        public var score: Double?

        public init(vectorString: Swift.String? = nil, score: Double? = nil) {
            self.vectorString = vectorString
            self.score = score
        }
    }
}
