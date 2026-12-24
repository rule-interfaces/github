#if App
    public import GitHub_API
    private import Time

    #if !os(Windows)
        private import ISO_9945_Kernel_Time
    #endif

    extension GitHub.API.App {

        public enum Clock {}
    }

    extension GitHub.API.App.Clock {
        public static func now() -> Swift.Int64 {
            Time.Instant.realtime().seconds
        }
    }
#endif
