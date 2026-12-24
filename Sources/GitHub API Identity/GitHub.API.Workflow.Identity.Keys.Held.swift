#if Identity
    import GitHub_API
    import IETF_RFC_7517

    extension GitHub.API.Workflow.Identity.Keys {
        struct Held: Sendable {
            let keys: IETF.RFC.`7517`.Key.Set
            let read: Int64
            let stale: Int64
        }
    }
#endif
