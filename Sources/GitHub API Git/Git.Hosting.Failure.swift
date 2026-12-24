#if Git
    public import Git
    public import Git_Hosting
    public import GitHub_API

    extension Git.Hosting.Failure {
        public init(_ failure: GitHub.API.Failure) {
            switch failure {
            case .unreachable: self = .unavailable
            default: self = .unknown
            }
        }
    }
#endif
