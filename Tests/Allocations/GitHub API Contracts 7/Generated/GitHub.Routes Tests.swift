#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import GitHub_API_Contracts_7
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("GitHubContracts7.Advisories.List.route", expected: 2) { Benchmark.consume(GitHubContracts7.Advisories.List.route) }
            Self.record("GitHubContracts7.Advisories.Get.route", expected: 2) { Benchmark.consume(GitHubContracts7.Advisories.Get.route) }
            Self.record("GitHubContracts7.Repos.PlanningStatuses.List.route", expected: 3) { Benchmark.consume(GitHubContracts7.Repos.PlanningStatuses.List.route) }
            Self.record("GitHubContracts7.Repos.PrivateVulnerabilityReporting.Get.route", expected: 3) { Benchmark.consume(GitHubContracts7.Repos.PrivateVulnerabilityReporting.Get.route) }
            Self.record("GitHubContracts7.Repos.PrivateVulnerabilityReporting.Replace.route", expected: 3) { Benchmark.consume(GitHubContracts7.Repos.PrivateVulnerabilityReporting.Replace.route) }
            Self.record("GitHubContracts7.Repos.PrivateVulnerabilityReporting.Delete.route", expected: 3) { Benchmark.consume(GitHubContracts7.Repos.PrivateVulnerabilityReporting.Delete.route) }
            Self.record("GitHubContracts7.Repos.Properties.Values.List.route", expected: 3) { Benchmark.consume(GitHubContracts7.Repos.Properties.Values.List.route) }
            Self.record("GitHubContracts7.Repos.Properties.Values.Update.route", expected: 3) { Benchmark.consume(GitHubContracts7.Repos.Properties.Values.Update.route) }
            Self.record("GitHubContracts7.Repos.Pulls.Comments.Reactions.List.route", expected: 4) { Benchmark.consume(GitHubContracts7.Repos.Pulls.Comments.Reactions.List.route) }
            Self.record("GitHubContracts7.Repos.Pulls.Comments.Reactions.Create.route", expected: 4) { Benchmark.consume(GitHubContracts7.Repos.Pulls.Comments.Reactions.Create.route) }
            Self.record("GitHubContracts7.Repos.Pulls.Comments.Reactions.Delete.route", expected: 4) { Benchmark.consume(GitHubContracts7.Repos.Pulls.Comments.Reactions.Delete.route) }
            Self.record("GitHubContracts7.Repos.Pulls.Comments.ListOwnerRepoQuery.route", expected: 3) { Benchmark.consume(GitHubContracts7.Repos.Pulls.Comments.ListOwnerRepoQuery.route) }
            Self.record("GitHubContracts7.Repos.Pulls.Comments.Get.route", expected: 3) { Benchmark.consume(GitHubContracts7.Repos.Pulls.Comments.Get.route) }
            Self.record("GitHubContracts7.Repos.Pulls.Comments.Update.route", expected: 3) { Benchmark.consume(GitHubContracts7.Repos.Pulls.Comments.Update.route) }
            Self.record("GitHubContracts7.Repos.Pulls.Comments.Delete.route", expected: 3) { Benchmark.consume(GitHubContracts7.Repos.Pulls.Comments.Delete.route) }
            Self.record("GitHubContracts7.Repos.Pulls.Comments.ListOwnerRepoPullNumber.route", expected: 5) { Benchmark.consume(GitHubContracts7.Repos.Pulls.Comments.ListOwnerRepoPullNumber.route) }
            Self.record("GitHubContracts7.Repos.Pulls.Comments.Create.route", expected: 4) { Benchmark.consume(GitHubContracts7.Repos.Pulls.Comments.Create.route) }
            Self.record("GitHubContracts7.Repos.Pulls.Comments.Replies.route", expected: 5) { Benchmark.consume(GitHubContracts7.Repos.Pulls.Comments.Replies.route) }
            Self.record("GitHubContracts7.Repos.Pulls.Artifacts.List.route", expected: 5) { Benchmark.consume(GitHubContracts7.Repos.Pulls.Artifacts.List.route) }
            Self.record("GitHubContracts7.Repos.Pulls.Artifacts.Get.route", expected: 5) { Benchmark.consume(GitHubContracts7.Repos.Pulls.Artifacts.Get.route) }
            Self.record("GitHubContracts7.Repos.Pulls.Artifacts.Replace.route", expected: 4) { Benchmark.consume(GitHubContracts7.Repos.Pulls.Artifacts.Replace.route) }
            Self.record("GitHubContracts7.Repos.Pulls.Artifacts.Update.route", expected: 4) { Benchmark.consume(GitHubContracts7.Repos.Pulls.Artifacts.Update.route) }
            Self.record("GitHubContracts7.Repos.Pulls.Artifacts.Delete.route", expected: 4) { Benchmark.consume(GitHubContracts7.Repos.Pulls.Artifacts.Delete.route) }
            Self.record("GitHubContracts7.Repos.Pulls.Commits.List.route", expected: 5) { Benchmark.consume(GitHubContracts7.Repos.Pulls.Commits.List.route) }
            Self.record("GitHubContracts7.Repos.Pulls.Files.List.route", expected: 5) { Benchmark.consume(GitHubContracts7.Repos.Pulls.Files.List.route) }
            Self.record("GitHubContracts7.Repos.Pulls.Merge.Get.route", expected: 5) { Benchmark.consume(GitHubContracts7.Repos.Pulls.Merge.Get.route) }
            Self.record("GitHubContracts7.Repos.Pulls.Merge.Replace.route", expected: 4) { Benchmark.consume(GitHubContracts7.Repos.Pulls.Merge.Replace.route) }
            Self.record("GitHubContracts7.Repos.Pulls.MergeAsync.Replace.route", expected: 4) { Benchmark.consume(GitHubContracts7.Repos.Pulls.MergeAsync.Replace.route) }
            Self.record("GitHubContracts7.Repos.Pulls.MergeAsync.Get.route", expected: 5) { Benchmark.consume(GitHubContracts7.Repos.Pulls.MergeAsync.Get.route) }
            Self.record("GitHubContracts7.Repos.Pulls.RequestedReviewers.Rerequest.Create.route", expected: 5) {
                Benchmark.consume(GitHubContracts7.Repos.Pulls.RequestedReviewers.Rerequest.Create.route)
            }
            Self.record("GitHubContracts7.Repos.Pulls.RequestedReviewers.Get.route", expected: 5) { Benchmark.consume(GitHubContracts7.Repos.Pulls.RequestedReviewers.Get.route) }
            Self.record("GitHubContracts7.Repos.Pulls.RequestedReviewers.Create.route", expected: 4) { Benchmark.consume(GitHubContracts7.Repos.Pulls.RequestedReviewers.Create.route) }
            Self.record("GitHubContracts7.Repos.Pulls.RequestedReviewers.Delete.route", expected: 5) { Benchmark.consume(GitHubContracts7.Repos.Pulls.RequestedReviewers.Delete.route) }
            Self.record("GitHubContracts7.Repos.Pulls.Reviews.Comments.List.route", expected: 5) { Benchmark.consume(GitHubContracts7.Repos.Pulls.Reviews.Comments.List.route) }
            Self.record("GitHubContracts7.Repos.Pulls.Reviews.Dismissals.Replace.route", expected: 5) { Benchmark.consume(GitHubContracts7.Repos.Pulls.Reviews.Dismissals.Replace.route) }
            Self.record("GitHubContracts7.Repos.Pulls.Reviews.List.route", expected: 5) { Benchmark.consume(GitHubContracts7.Repos.Pulls.Reviews.List.route) }
            Self.record("GitHubContracts7.Repos.Pulls.Reviews.Create.route", expected: 4) { Benchmark.consume(GitHubContracts7.Repos.Pulls.Reviews.Create.route) }
            Self.record("GitHubContracts7.Repos.Pulls.Reviews.Get.route", expected: 5) { Benchmark.consume(GitHubContracts7.Repos.Pulls.Reviews.Get.route) }
            Self.record("GitHubContracts7.Repos.Pulls.Reviews.Replace.route", expected: 4) { Benchmark.consume(GitHubContracts7.Repos.Pulls.Reviews.Replace.route) }
            Self.record("GitHubContracts7.Repos.Pulls.Reviews.Delete.route", expected: 4) { Benchmark.consume(GitHubContracts7.Repos.Pulls.Reviews.Delete.route) }
            Self.record("GitHubContracts7.Repos.Pulls.Reviews.Events.route", expected: 5) { Benchmark.consume(GitHubContracts7.Repos.Pulls.Reviews.Events.route) }
            Self.record("GitHubContracts7.Repos.Pulls.UpdateBranch.Replace.route", expected: 4) { Benchmark.consume(GitHubContracts7.Repos.Pulls.UpdateBranch.Replace.route) }
            Self.record("GitHubContracts7.Repos.Pulls.List.route", expected: 3) { Benchmark.consume(GitHubContracts7.Repos.Pulls.List.route) }
            Self.record("GitHubContracts7.Repos.Pulls.Create.route", expected: 3) { Benchmark.consume(GitHubContracts7.Repos.Pulls.Create.route) }
            Self.record("GitHubContracts7.Repos.Pulls.Get.route", expected: 4) { Benchmark.consume(GitHubContracts7.Repos.Pulls.Get.route) }
            Self.record("GitHubContracts7.Repos.Pulls.Update.route", expected: 3) { Benchmark.consume(GitHubContracts7.Repos.Pulls.Update.route) }
            Self.record("GitHubContracts7.Repos.Pulls.Codespaces.route", expected: 4) { Benchmark.consume(GitHubContracts7.Repos.Pulls.Codespaces.route) }
            Self.record("GitHubContracts7.Repos.Pulls.CopilotCodeReview.route", expected: 4) { Benchmark.consume(GitHubContracts7.Repos.Pulls.CopilotCodeReview.route) }
            Self.record("GitHubContracts7.Repos.Readme.GetOwnerRepoQuery.route", expected: 3) { Benchmark.consume(GitHubContracts7.Repos.Readme.GetOwnerRepoQuery.route) }
            Self.record("GitHubContracts7.Repos.Readme.GetOwnerRepoDir.route", expected: 3) { Benchmark.consume(GitHubContracts7.Repos.Readme.GetOwnerRepoDir.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("GitHubContracts7.Repos.Releases.Assets.Get.route", expected: 3) { Benchmark.consume(GitHubContracts7.Repos.Releases.Assets.Get.route) }
            Self.record("GitHubContracts7.Repos.Releases.Assets.Update.route", expected: 3) { Benchmark.consume(GitHubContracts7.Repos.Releases.Assets.Update.route) }
            Self.record("GitHubContracts7.Repos.Releases.Assets.Delete.route", expected: 3) { Benchmark.consume(GitHubContracts7.Repos.Releases.Assets.Delete.route) }
            Self.record("GitHubContracts7.Repos.Releases.Assets.List.route", expected: 5) { Benchmark.consume(GitHubContracts7.Repos.Releases.Assets.List.route) }
            Self.record("GitHubContracts7.Repos.Releases.Assets.Create.route", expected: 4) { Benchmark.consume(GitHubContracts7.Repos.Releases.Assets.Create.route) }
            Self.record("GitHubContracts7.Repos.Releases.GenerateNotes.Create.route", expected: 3) { Benchmark.consume(GitHubContracts7.Repos.Releases.GenerateNotes.Create.route) }
            Self.record("GitHubContracts7.Repos.Releases.Latest.Get.route", expected: 3) { Benchmark.consume(GitHubContracts7.Repos.Releases.Latest.Get.route) }
            Self.record("GitHubContracts7.Repos.Releases.Tags.Get.route", expected: 3) { Benchmark.consume(GitHubContracts7.Repos.Releases.Tags.Get.route) }
            Self.record("GitHubContracts7.Repos.Releases.Reactions.List.route", expected: 5) { Benchmark.consume(GitHubContracts7.Repos.Releases.Reactions.List.route) }
            Self.record("GitHubContracts7.Repos.Releases.Reactions.Create.route", expected: 4) { Benchmark.consume(GitHubContracts7.Repos.Releases.Reactions.Create.route) }
            Self.record("GitHubContracts7.Repos.Releases.Reactions.Delete.route", expected: 4) { Benchmark.consume(GitHubContracts7.Repos.Releases.Reactions.Delete.route) }
            Self.record("GitHubContracts7.Repos.Releases.List.route", expected: 3) { Benchmark.consume(GitHubContracts7.Repos.Releases.List.route) }
            Self.record("GitHubContracts7.Repos.Releases.Create.route", expected: 3) { Benchmark.consume(GitHubContracts7.Repos.Releases.Create.route) }
            Self.record("GitHubContracts7.Repos.Releases.Get.route", expected: 4) { Benchmark.consume(GitHubContracts7.Repos.Releases.Get.route) }
            Self.record("GitHubContracts7.Repos.Releases.Update.route", expected: 3) { Benchmark.consume(GitHubContracts7.Repos.Releases.Update.route) }
            Self.record("GitHubContracts7.Repos.Releases.Delete.route", expected: 3) { Benchmark.consume(GitHubContracts7.Repos.Releases.Delete.route) }
            Self.record("GitHubContracts7.Repos.Rules.Branches.List.route", expected: 3) { Benchmark.consume(GitHubContracts7.Repos.Rules.Branches.List.route) }
            Self.record("GitHubContracts7.Repos.Rulesets.RuleSuites.List.route", expected: 3) { Benchmark.consume(GitHubContracts7.Repos.Rulesets.RuleSuites.List.route) }
            Self.record("GitHubContracts7.Repos.Rulesets.RuleSuites.Get.route", expected: 3) { Benchmark.consume(GitHubContracts7.Repos.Rulesets.RuleSuites.Get.route) }
            Self.record("GitHubContracts7.Repos.Rulesets.History.List.route", expected: 5) { Benchmark.consume(GitHubContracts7.Repos.Rulesets.History.List.route) }
            Self.record("GitHubContracts7.Repos.Rulesets.History.Get.route", expected: 4) { Benchmark.consume(GitHubContracts7.Repos.Rulesets.History.Get.route) }
            Self.record("GitHubContracts7.Repos.Rulesets.List.route", expected: 3) { Benchmark.consume(GitHubContracts7.Repos.Rulesets.List.route) }
            Self.record("GitHubContracts7.Repos.Rulesets.Create.route", expected: 3) { Benchmark.consume(GitHubContracts7.Repos.Rulesets.Create.route) }
            Self.record("GitHubContracts7.Repos.Rulesets.Get.route", expected: 4) { Benchmark.consume(GitHubContracts7.Repos.Rulesets.Get.route) }
            Self.record("GitHubContracts7.Repos.Rulesets.Replace.route", expected: 3) { Benchmark.consume(GitHubContracts7.Repos.Rulesets.Replace.route) }
            Self.record("GitHubContracts7.Repos.Rulesets.Delete.route", expected: 3) { Benchmark.consume(GitHubContracts7.Repos.Rulesets.Delete.route) }
            Self.record("GitHubContracts7.Repos.SecretScanning.Alerts.Locations.List.route", expected: 4) { Benchmark.consume(GitHubContracts7.Repos.SecretScanning.Alerts.Locations.List.route) }
            Self.record("GitHubContracts7.Repos.SecretScanning.Alerts.List.route", expected: 3) { Benchmark.consume(GitHubContracts7.Repos.SecretScanning.Alerts.List.route) }
            Self.record("GitHubContracts7.Repos.SecretScanning.Alerts.Get.route", expected: 3) { Benchmark.consume(GitHubContracts7.Repos.SecretScanning.Alerts.Get.route) }
            Self.record("GitHubContracts7.Repos.SecretScanning.Alerts.Update.route", expected: 3) { Benchmark.consume(GitHubContracts7.Repos.SecretScanning.Alerts.Update.route) }
            Self.record("GitHubContracts7.Repos.SecretScanning.CustomPatterns.DryRuns.Create.route", expected: 3) {
                Benchmark.consume(GitHubContracts7.Repos.SecretScanning.CustomPatterns.DryRuns.Create.route)
            }
            Self.record("GitHubContracts7.Repos.SecretScanning.CustomPatterns.DryRuns.Get.route", expected: 3) {
                Benchmark.consume(GitHubContracts7.Repos.SecretScanning.CustomPatterns.DryRuns.Get.route)
            }
            Self.record("GitHubContracts7.Repos.SecretScanning.CustomPatterns.DryRuns.Delete.route", expected: 3) {
                Benchmark.consume(GitHubContracts7.Repos.SecretScanning.CustomPatterns.DryRuns.Delete.route)
            }
            Self.record("GitHubContracts7.Repos.SecretScanning.CustomPatterns.List.route", expected: 3) { Benchmark.consume(GitHubContracts7.Repos.SecretScanning.CustomPatterns.List.route) }
            Self.record("GitHubContracts7.Repos.SecretScanning.CustomPatterns.Create.route", expected: 3) { Benchmark.consume(GitHubContracts7.Repos.SecretScanning.CustomPatterns.Create.route) }
            Self.record("GitHubContracts7.Repos.SecretScanning.CustomPatterns.Delete.route", expected: 3) { Benchmark.consume(GitHubContracts7.Repos.SecretScanning.CustomPatterns.Delete.route) }
            Self.record("GitHubContracts7.Repos.SecretScanning.CustomPatterns.Update.route", expected: 3) { Benchmark.consume(GitHubContracts7.Repos.SecretScanning.CustomPatterns.Update.route) }
            Self.record("GitHubContracts7.Repos.SecretScanning.PushProtectionBypasses.Create.route", expected: 4) {
                Benchmark.consume(GitHubContracts7.Repos.SecretScanning.PushProtectionBypasses.Create.route)
            }
            Self.record("GitHubContracts7.Repos.SecretScanning.ScanHistory.Get.route", expected: 3) { Benchmark.consume(GitHubContracts7.Repos.SecretScanning.ScanHistory.Get.route) }
            Self.record("GitHubContracts7.Repos.SecurityAdvisories.Reports.Create.route", expected: 4) { Benchmark.consume(GitHubContracts7.Repos.SecurityAdvisories.Reports.Create.route) }
            Self.record("GitHubContracts7.Repos.SecurityAdvisories.Comments.List.route", expected: 4) { Benchmark.consume(GitHubContracts7.Repos.SecurityAdvisories.Comments.List.route) }
            Self.record("GitHubContracts7.Repos.SecurityAdvisories.Comments.Create.route", expected: 4) { Benchmark.consume(GitHubContracts7.Repos.SecurityAdvisories.Comments.Create.route) }
            Self.record("GitHubContracts7.Repos.SecurityAdvisories.Comments.Get.route", expected: 4) { Benchmark.consume(GitHubContracts7.Repos.SecurityAdvisories.Comments.Get.route) }
            Self.record("GitHubContracts7.Repos.SecurityAdvisories.Comments.Update.route", expected: 4) { Benchmark.consume(GitHubContracts7.Repos.SecurityAdvisories.Comments.Update.route) }
            Self.record("GitHubContracts7.Repos.SecurityAdvisories.List.route", expected: 3) { Benchmark.consume(GitHubContracts7.Repos.SecurityAdvisories.List.route) }
            Self.record("GitHubContracts7.Repos.SecurityAdvisories.Create.route", expected: 3) { Benchmark.consume(GitHubContracts7.Repos.SecurityAdvisories.Create.route) }
            Self.record("GitHubContracts7.Repos.SecurityAdvisories.Get.route", expected: 3) { Benchmark.consume(GitHubContracts7.Repos.SecurityAdvisories.Get.route) }
            Self.record("GitHubContracts7.Repos.SecurityAdvisories.Update.route", expected: 3) { Benchmark.consume(GitHubContracts7.Repos.SecurityAdvisories.Update.route) }
            Self.record("GitHubContracts7.Repos.SecurityAdvisories.Cve.route", expected: 4) { Benchmark.consume(GitHubContracts7.Repos.SecurityAdvisories.Cve.route) }
            Self.record("GitHubContracts7.Repos.SecurityAdvisories.Forks.route", expected: 4) { Benchmark.consume(GitHubContracts7.Repos.SecurityAdvisories.Forks.route) }
        }

        @Test
        func `Routes 3`() {
            Self.record("GitHubContracts7.Repos.Stacks.List.route", expected: 3) { Benchmark.consume(GitHubContracts7.Repos.Stacks.List.route) }
            Self.record("GitHubContracts7.Repos.Stacks.Create.route", expected: 3) { Benchmark.consume(GitHubContracts7.Repos.Stacks.Create.route) }
            Self.record("GitHubContracts7.Repos.Stacks.Get.route", expected: 3) { Benchmark.consume(GitHubContracts7.Repos.Stacks.Get.route) }
            Self.record("GitHubContracts7.Repos.Stacks.Add.route", expected: 4) { Benchmark.consume(GitHubContracts7.Repos.Stacks.Add.route) }
            Self.record("GitHubContracts7.Repos.Stacks.Unstack.route", expected: 4) { Benchmark.consume(GitHubContracts7.Repos.Stacks.Unstack.route) }
            Self.record("GitHubContracts7.Repos.Stargazers.Count.Get.route", expected: 3) { Benchmark.consume(GitHubContracts7.Repos.Stargazers.Count.Get.route) }
            Self.record("GitHubContracts7.Repos.Stargazers.History.List.route", expected: 3) { Benchmark.consume(GitHubContracts7.Repos.Stargazers.History.List.route) }
            Self.record("GitHubContracts7.Repos.Stargazers.List.route", expected: 3) { Benchmark.consume(GitHubContracts7.Repos.Stargazers.List.route) }
            Self.record("GitHubContracts7.Repos.Stargazers.Timed.route", expected: 3) { Benchmark.consume(GitHubContracts7.Repos.Stargazers.Timed.route) }
            Self.record("GitHubContracts7.Repos.Stats.CodeFrequency.List.route", expected: 3) { Benchmark.consume(GitHubContracts7.Repos.Stats.CodeFrequency.List.route) }
            Self.record("GitHubContracts7.Repos.Stats.CommitActivity.List.route", expected: 3) { Benchmark.consume(GitHubContracts7.Repos.Stats.CommitActivity.List.route) }
            Self.record("GitHubContracts7.Repos.Stats.Contributors.List.route", expected: 3) { Benchmark.consume(GitHubContracts7.Repos.Stats.Contributors.List.route) }
            Self.record("GitHubContracts7.Repos.Stats.Participation.Get.route", expected: 3) { Benchmark.consume(GitHubContracts7.Repos.Stats.Participation.Get.route) }
            Self.record("GitHubContracts7.Repos.Stats.PunchCard.List.route", expected: 3) { Benchmark.consume(GitHubContracts7.Repos.Stats.PunchCard.List.route) }
            Self.record("GitHubContracts7.Repos.Statuses.Update.route", expected: 3) { Benchmark.consume(GitHubContracts7.Repos.Statuses.Update.route) }
            Self.record("GitHubContracts7.Repos.Subscribers.List.route", expected: 3) { Benchmark.consume(GitHubContracts7.Repos.Subscribers.List.route) }
            Self.record("GitHubContracts7.Repos.Subscription.Get.route", expected: 3) { Benchmark.consume(GitHubContracts7.Repos.Subscription.Get.route) }
            Self.record("GitHubContracts7.Repos.Subscription.Replace.route", expected: 3) { Benchmark.consume(GitHubContracts7.Repos.Subscription.Replace.route) }
            Self.record("GitHubContracts7.Repos.Subscription.Delete.route", expected: 3) { Benchmark.consume(GitHubContracts7.Repos.Subscription.Delete.route) }
            Self.record("GitHubContracts7.Repos.Tags.List.route", expected: 3) { Benchmark.consume(GitHubContracts7.Repos.Tags.List.route) }
            Self.record("GitHubContracts7.Repos.Tarball.Get.route", expected: 3) { Benchmark.consume(GitHubContracts7.Repos.Tarball.Get.route) }
            Self.record("GitHubContracts7.Repos.Teams.List.route", expected: 3) { Benchmark.consume(GitHubContracts7.Repos.Teams.List.route) }
            Self.record("GitHubContracts7.Repos.Topics.Get.route", expected: 3) { Benchmark.consume(GitHubContracts7.Repos.Topics.Get.route) }
            Self.record("GitHubContracts7.Repos.Topics.Replace.route", expected: 3) { Benchmark.consume(GitHubContracts7.Repos.Topics.Replace.route) }
            Self.record("GitHubContracts7.Repos.Traffic.Clones.Get.route", expected: 3) { Benchmark.consume(GitHubContracts7.Repos.Traffic.Clones.Get.route) }
            Self.record("GitHubContracts7.Repos.Traffic.Popular.Paths.List.route", expected: 3) { Benchmark.consume(GitHubContracts7.Repos.Traffic.Popular.Paths.List.route) }
            Self.record("GitHubContracts7.Repos.Traffic.Popular.Referrers.List.route", expected: 3) { Benchmark.consume(GitHubContracts7.Repos.Traffic.Popular.Referrers.List.route) }
            Self.record("GitHubContracts7.Repos.Traffic.Views.Get.route", expected: 3) { Benchmark.consume(GitHubContracts7.Repos.Traffic.Views.Get.route) }
            Self.record("GitHubContracts7.Repos.VulnerabilityAlerts.Get.route", expected: 3) { Benchmark.consume(GitHubContracts7.Repos.VulnerabilityAlerts.Get.route) }
            Self.record("GitHubContracts7.Repos.VulnerabilityAlerts.Replace.route", expected: 3) { Benchmark.consume(GitHubContracts7.Repos.VulnerabilityAlerts.Replace.route) }
            Self.record("GitHubContracts7.Repos.VulnerabilityAlerts.Delete.route", expected: 3) { Benchmark.consume(GitHubContracts7.Repos.VulnerabilityAlerts.Delete.route) }
            Self.record("GitHubContracts7.Repos.Zipball.Get.route", expected: 3) { Benchmark.consume(GitHubContracts7.Repos.Zipball.Get.route) }
        }
    }
#endif
