#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import GitHub_API_Calls_1
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("GitHubContracts.API.Get.route", expected: 1) { Benchmark.consume(GitHubContracts.API.Get.route) }
        }
    }
#endif
