#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import GitHub_API_Contracts_11
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("GitHubContracts11.Versions.List.route", expected: 2) { Benchmark.consume(GitHubContracts11.Versions.List.route) }
            Self.record("GitHubContracts11.Zen.Get.route", expected: 2) { Benchmark.consume(GitHubContracts11.Zen.Get.route) }
        }
    }
#endif
