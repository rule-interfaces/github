#if Identity
    public import GitHub_API
    public import IETF_RFC_7519

    extension GitHub.API.Workflow.Identity {
        // UNFROZEN: errors gain cases as more is checked.
        public enum Failure: Swift.Error, Hashable, Sendable {
            case unreadable
            case unknown
            case forged
            case claims(IETF.RFC.`7519`.JWT.Claims.Error)
            case keys(GitHub.API.Failure)
        }
    }
#endif
