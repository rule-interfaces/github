#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import GitHub_API_Contracts_12
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("GitHubContracts12.Orgs.Get.route", expected: 2) { Benchmark.consume(GitHubContracts12.Orgs.Get.route) }
            Self.record("GitHubContracts12.Orgs.UpdateOrgRequest.route", expected: 2) { Benchmark.consume(GitHubContracts12.Orgs.UpdateOrgRequest.route) }
            Self.record("GitHubContracts12.Orgs.Delete.route", expected: 2) { Benchmark.consume(GitHubContracts12.Orgs.Delete.route) }
            Self.record("GitHubContracts12.Orgs.UpdateOrgSecurityProduct.route", expected: 3) { Benchmark.consume(GitHubContracts12.Orgs.UpdateOrgSecurityProduct.route) }
            Self.record("GitHubContracts12.Repos.Get.route", expected: 2) { Benchmark.consume(GitHubContracts12.Repos.Get.route) }
            Self.record("GitHubContracts12.Repos.Update.route", expected: 2) { Benchmark.consume(GitHubContracts12.Repos.Update.route) }
            Self.record("GitHubContracts12.Repos.Delete.route", expected: 2) { Benchmark.consume(GitHubContracts12.Repos.Delete.route) }
            Self.record("GitHubContracts12.Repos.Dispatches.route", expected: 3) { Benchmark.consume(GitHubContracts12.Repos.Dispatches.route) }
            Self.record("GitHubContracts12.Repos.MergeUpstream.route", expected: 3) { Benchmark.consume(GitHubContracts12.Repos.MergeUpstream.route) }
            Self.record("GitHubContracts12.Repos.Merges.route", expected: 3) { Benchmark.consume(GitHubContracts12.Repos.Merges.route) }
            Self.record("GitHubContracts12.Repos.Transfer.route", expected: 3) { Benchmark.consume(GitHubContracts12.Repos.Transfer.route) }
            Self.record("GitHubContracts12.Repos.Generate.route", expected: 3) { Benchmark.consume(GitHubContracts12.Repos.Generate.route) }
        }
    }
#endif
