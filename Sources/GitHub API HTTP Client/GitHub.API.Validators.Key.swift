#if HTTPClient
    import Byte
    import Cardinal
    import GitHub_API
    import HTTP
    import HTTP_Client
    import IETF_RFC_9110
    import Synchronization

    extension GitHub.API.Validators {
        struct Key: Swift.Hashable, Swift.Sendable {
            let target: IETF.RFC.`9110`.Target
            let headers: IETF.RFC.`9110`.Message.Headers
        }
    }
#endif
