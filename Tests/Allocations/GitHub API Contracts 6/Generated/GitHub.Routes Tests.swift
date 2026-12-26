#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import GitHub_API_Contracts_6
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("GitHubContracts6.Repos.Git.Blobs.Create.route", expected: 3) { Benchmark.consume(GitHubContracts6.Repos.Git.Blobs.Create.route) }
            Self.record("GitHubContracts6.Repos.Git.Blobs.Get.route", expected: 3) { Benchmark.consume(GitHubContracts6.Repos.Git.Blobs.Get.route) }
            Self.record("GitHubContracts6.Repos.Git.Commits.Create.route", expected: 3) { Benchmark.consume(GitHubContracts6.Repos.Git.Commits.Create.route) }
            Self.record("GitHubContracts6.Repos.Git.Commits.Get.route", expected: 3) { Benchmark.consume(GitHubContracts6.Repos.Git.Commits.Get.route) }
            Self.record("GitHubContracts6.Repos.Git.MatchingRefs.List.route", expected: 3) { Benchmark.consume(GitHubContracts6.Repos.Git.MatchingRefs.List.route) }
            Self.record("GitHubContracts6.Repos.Git.Ref.Get.route", expected: 3) { Benchmark.consume(GitHubContracts6.Repos.Git.Ref.Get.route) }
            Self.record("GitHubContracts6.Repos.Git.Refs.Create.route", expected: 3) { Benchmark.consume(GitHubContracts6.Repos.Git.Refs.Create.route) }
            Self.record("GitHubContracts6.Repos.Git.Refs.Update.route", expected: 3) { Benchmark.consume(GitHubContracts6.Repos.Git.Refs.Update.route) }
            Self.record("GitHubContracts6.Repos.Git.Refs.Delete.route", expected: 3) { Benchmark.consume(GitHubContracts6.Repos.Git.Refs.Delete.route) }
            Self.record("GitHubContracts6.Repos.Git.Tags.Create.route", expected: 3) { Benchmark.consume(GitHubContracts6.Repos.Git.Tags.Create.route) }
            Self.record("GitHubContracts6.Repos.Git.Tags.Get.route", expected: 3) { Benchmark.consume(GitHubContracts6.Repos.Git.Tags.Get.route) }
            Self.record("GitHubContracts6.Repos.Git.Trees.Create.route", expected: 3) { Benchmark.consume(GitHubContracts6.Repos.Git.Trees.Create.route) }
            Self.record("GitHubContracts6.Repos.Git.Trees.Get.route", expected: 3) { Benchmark.consume(GitHubContracts6.Repos.Git.Trees.Get.route) }
            Self.record("GitHubContracts6.Repos.HashAlgorithm.Get.route", expected: 3) { Benchmark.consume(GitHubContracts6.Repos.HashAlgorithm.Get.route) }
            Self.record("GitHubContracts6.Repos.Hooks.Config.Get.route", expected: 4) { Benchmark.consume(GitHubContracts6.Repos.Hooks.Config.Get.route) }
            Self.record("GitHubContracts6.Repos.Hooks.Config.Update.route", expected: 4) { Benchmark.consume(GitHubContracts6.Repos.Hooks.Config.Update.route) }
            Self.record("GitHubContracts6.Repos.Hooks.Deliveries.List.route", expected: 4) { Benchmark.consume(GitHubContracts6.Repos.Hooks.Deliveries.List.route) }
            Self.record("GitHubContracts6.Repos.Hooks.Deliveries.Get.route", expected: 4) { Benchmark.consume(GitHubContracts6.Repos.Hooks.Deliveries.Get.route) }
            Self.record("GitHubContracts6.Repos.Hooks.Deliveries.Attempts.route", expected: 5) { Benchmark.consume(GitHubContracts6.Repos.Hooks.Deliveries.Attempts.route) }
            Self.record("GitHubContracts6.Repos.Hooks.List.route", expected: 3) { Benchmark.consume(GitHubContracts6.Repos.Hooks.List.route) }
            Self.record("GitHubContracts6.Repos.Hooks.Create.route", expected: 3) { Benchmark.consume(GitHubContracts6.Repos.Hooks.Create.route) }
            Self.record("GitHubContracts6.Repos.Hooks.Get.route", expected: 3) { Benchmark.consume(GitHubContracts6.Repos.Hooks.Get.route) }
            Self.record("GitHubContracts6.Repos.Hooks.Update.route", expected: 3) { Benchmark.consume(GitHubContracts6.Repos.Hooks.Update.route) }
            Self.record("GitHubContracts6.Repos.Hooks.Delete.route", expected: 3) { Benchmark.consume(GitHubContracts6.Repos.Hooks.Delete.route) }
            Self.record("GitHubContracts6.Repos.Hooks.Pings.route", expected: 4) { Benchmark.consume(GitHubContracts6.Repos.Hooks.Pings.route) }
            Self.record("GitHubContracts6.Repos.Hooks.Tests.route", expected: 4) { Benchmark.consume(GitHubContracts6.Repos.Hooks.Tests.route) }
            Self.record("GitHubContracts6.Repos.ImmutableReleases.Get.route", expected: 3) { Benchmark.consume(GitHubContracts6.Repos.ImmutableReleases.Get.route) }
            Self.record("GitHubContracts6.Repos.ImmutableReleases.Replace.route", expected: 3) { Benchmark.consume(GitHubContracts6.Repos.ImmutableReleases.Replace.route) }
            Self.record("GitHubContracts6.Repos.ImmutableReleases.Delete.route", expected: 3) { Benchmark.consume(GitHubContracts6.Repos.ImmutableReleases.Delete.route) }
            Self.record("GitHubContracts6.Repos.Import.Authors.List.route", expected: 3) { Benchmark.consume(GitHubContracts6.Repos.Import.Authors.List.route) }
            Self.record("GitHubContracts6.Repos.Import.Authors.Update.route", expected: 3) { Benchmark.consume(GitHubContracts6.Repos.Import.Authors.Update.route) }
            Self.record("GitHubContracts6.Repos.Import.LargeFiles.List.route", expected: 3) { Benchmark.consume(GitHubContracts6.Repos.Import.LargeFiles.List.route) }
            Self.record("GitHubContracts6.Repos.Import.Lfs.Update.route", expected: 3) { Benchmark.consume(GitHubContracts6.Repos.Import.Lfs.Update.route) }
            Self.record("GitHubContracts6.Repos.Import.Get.route", expected: 3) { Benchmark.consume(GitHubContracts6.Repos.Import.Get.route) }
            Self.record("GitHubContracts6.Repos.Import.Replace.route", expected: 3) { Benchmark.consume(GitHubContracts6.Repos.Import.Replace.route) }
            Self.record("GitHubContracts6.Repos.Import.Update.route", expected: 3) { Benchmark.consume(GitHubContracts6.Repos.Import.Update.route) }
            Self.record("GitHubContracts6.Repos.Import.Delete.route", expected: 3) { Benchmark.consume(GitHubContracts6.Repos.Import.Delete.route) }
            Self.record("GitHubContracts6.Repos.Installation.Get.route", expected: 3) { Benchmark.consume(GitHubContracts6.Repos.Installation.Get.route) }
            Self.record("GitHubContracts6.Repos.InteractionLimits.Pulls.BypassList.List.route", expected: 4) {
                Benchmark.consume(GitHubContracts6.Repos.InteractionLimits.Pulls.BypassList.List.route)
            }
            Self.record("GitHubContracts6.Repos.InteractionLimits.Pulls.BypassList.Replace.route", expected: 4) {
                Benchmark.consume(GitHubContracts6.Repos.InteractionLimits.Pulls.BypassList.Replace.route)
            }
            Self.record("GitHubContracts6.Repos.InteractionLimits.Pulls.BypassList.Delete.route", expected: 4) {
                Benchmark.consume(GitHubContracts6.Repos.InteractionLimits.Pulls.BypassList.Delete.route)
            }
            Self.record("GitHubContracts6.Repos.InteractionLimits.Pulls.CreationCap.Get.route", expected: 4) {
                Benchmark.consume(GitHubContracts6.Repos.InteractionLimits.Pulls.CreationCap.Get.route)
            }
            Self.record("GitHubContracts6.Repos.InteractionLimits.Pulls.CreationCap.Update.route", expected: 4) {
                Benchmark.consume(GitHubContracts6.Repos.InteractionLimits.Pulls.CreationCap.Update.route)
            }
            Self.record("GitHubContracts6.Repos.InteractionLimits.Get.route", expected: 3) { Benchmark.consume(GitHubContracts6.Repos.InteractionLimits.Get.route) }
            Self.record("GitHubContracts6.Repos.InteractionLimits.Replace.route", expected: 3) { Benchmark.consume(GitHubContracts6.Repos.InteractionLimits.Replace.route) }
            Self.record("GitHubContracts6.Repos.InteractionLimits.Delete.route", expected: 3) { Benchmark.consume(GitHubContracts6.Repos.InteractionLimits.Delete.route) }
            Self.record("GitHubContracts6.Repos.Invitations.List.route", expected: 3) { Benchmark.consume(GitHubContracts6.Repos.Invitations.List.route) }
            Self.record("GitHubContracts6.Repos.Invitations.Update.route", expected: 3) { Benchmark.consume(GitHubContracts6.Repos.Invitations.Update.route) }
            Self.record("GitHubContracts6.Repos.Invitations.Delete.route", expected: 3) { Benchmark.consume(GitHubContracts6.Repos.Invitations.Delete.route) }
            Self.record("GitHubContracts6.Repos.IssueTypes.List.route", expected: 3) { Benchmark.consume(GitHubContracts6.Repos.IssueTypes.List.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("GitHubContracts6.Repos.Issues.Comments.Pin.Replace.route", expected: 4) { Benchmark.consume(GitHubContracts6.Repos.Issues.Comments.Pin.Replace.route) }
            Self.record("GitHubContracts6.Repos.Issues.Comments.Pin.Delete.route", expected: 4) { Benchmark.consume(GitHubContracts6.Repos.Issues.Comments.Pin.Delete.route) }
            Self.record("GitHubContracts6.Repos.Issues.Comments.Reactions.List.route", expected: 4) { Benchmark.consume(GitHubContracts6.Repos.Issues.Comments.Reactions.List.route) }
            Self.record("GitHubContracts6.Repos.Issues.Comments.Reactions.Create.route", expected: 4) { Benchmark.consume(GitHubContracts6.Repos.Issues.Comments.Reactions.Create.route) }
            Self.record("GitHubContracts6.Repos.Issues.Comments.Reactions.Delete.route", expected: 4) { Benchmark.consume(GitHubContracts6.Repos.Issues.Comments.Reactions.Delete.route) }
            Self.record("GitHubContracts6.Repos.Issues.Comments.ListOwnerRepoQuery.route", expected: 3) { Benchmark.consume(GitHubContracts6.Repos.Issues.Comments.ListOwnerRepoQuery.route) }
            Self.record("GitHubContracts6.Repos.Issues.Comments.Get.route", expected: 3) { Benchmark.consume(GitHubContracts6.Repos.Issues.Comments.Get.route) }
            Self.record("GitHubContracts6.Repos.Issues.Comments.Update.route", expected: 3) { Benchmark.consume(GitHubContracts6.Repos.Issues.Comments.Update.route) }
            Self.record("GitHubContracts6.Repos.Issues.Comments.Delete.route", expected: 3) { Benchmark.consume(GitHubContracts6.Repos.Issues.Comments.Delete.route) }
            Self.record("GitHubContracts6.Repos.Issues.Comments.ListOwnerRepoIssueNumber.route", expected: 5) {
                Benchmark.consume(GitHubContracts6.Repos.Issues.Comments.ListOwnerRepoIssueNumber.route)
            }
            Self.record("GitHubContracts6.Repos.Issues.Comments.Create.route", expected: 4) { Benchmark.consume(GitHubContracts6.Repos.Issues.Comments.Create.route) }
            Self.record("GitHubContracts6.Repos.Issues.Events.ListOwnerRepoQuery.route", expected: 3) { Benchmark.consume(GitHubContracts6.Repos.Issues.Events.ListOwnerRepoQuery.route) }
            Self.record("GitHubContracts6.Repos.Issues.Events.Get.route", expected: 3) { Benchmark.consume(GitHubContracts6.Repos.Issues.Events.Get.route) }
            Self.record("GitHubContracts6.Repos.Issues.Events.ListOwnerRepoIssueNumber.route", expected: 5) { Benchmark.consume(GitHubContracts6.Repos.Issues.Events.ListOwnerRepoIssueNumber.route) }
            Self.record("GitHubContracts6.Repos.Issues.Artifacts.List.route", expected: 5) { Benchmark.consume(GitHubContracts6.Repos.Issues.Artifacts.List.route) }
            Self.record("GitHubContracts6.Repos.Issues.Artifacts.Create.route", expected: 4) { Benchmark.consume(GitHubContracts6.Repos.Issues.Artifacts.Create.route) }
            Self.record("GitHubContracts6.Repos.Issues.Artifacts.Get.route", expected: 5) { Benchmark.consume(GitHubContracts6.Repos.Issues.Artifacts.Get.route) }
            Self.record("GitHubContracts6.Repos.Issues.Artifacts.Update.route", expected: 4) { Benchmark.consume(GitHubContracts6.Repos.Issues.Artifacts.Update.route) }
            Self.record("GitHubContracts6.Repos.Issues.Artifacts.Delete.route", expected: 5) { Benchmark.consume(GitHubContracts6.Repos.Issues.Artifacts.Delete.route) }
            Self.record("GitHubContracts6.Repos.Issues.Assignees.Create.route", expected: 4) { Benchmark.consume(GitHubContracts6.Repos.Issues.Assignees.Create.route) }
            Self.record("GitHubContracts6.Repos.Issues.Assignees.Delete.route", expected: 5) { Benchmark.consume(GitHubContracts6.Repos.Issues.Assignees.Delete.route) }
            Self.record("GitHubContracts6.Repos.Issues.Assignees.Get.route", expected: 5) { Benchmark.consume(GitHubContracts6.Repos.Issues.Assignees.Get.route) }
            Self.record("GitHubContracts6.Repos.Issues.Dependencies.BlockedBy.List.route", expected: 4) { Benchmark.consume(GitHubContracts6.Repos.Issues.Dependencies.BlockedBy.List.route) }
            Self.record("GitHubContracts6.Repos.Issues.Dependencies.BlockedBy.Create.route", expected: 4) { Benchmark.consume(GitHubContracts6.Repos.Issues.Dependencies.BlockedBy.Create.route) }
            Self.record("GitHubContracts6.Repos.Issues.Dependencies.BlockedBy.Delete.route", expected: 4) { Benchmark.consume(GitHubContracts6.Repos.Issues.Dependencies.BlockedBy.Delete.route) }
            Self.record("GitHubContracts6.Repos.Issues.Dependencies.Blocking.List.route", expected: 4) { Benchmark.consume(GitHubContracts6.Repos.Issues.Dependencies.Blocking.List.route) }
            Self.record("GitHubContracts6.Repos.Issues.IssueFieldValues.List.route", expected: 5) { Benchmark.consume(GitHubContracts6.Repos.Issues.IssueFieldValues.List.route) }
            Self.record("GitHubContracts6.Repos.Issues.IssueFieldValues.Create.route", expected: 4) { Benchmark.consume(GitHubContracts6.Repos.Issues.IssueFieldValues.Create.route) }
            Self.record("GitHubContracts6.Repos.Issues.IssueFieldValues.Replace.route", expected: 4) { Benchmark.consume(GitHubContracts6.Repos.Issues.IssueFieldValues.Replace.route) }
            Self.record("GitHubContracts6.Repos.Issues.IssueFieldValues.Delete.route", expected: 5) { Benchmark.consume(GitHubContracts6.Repos.Issues.IssueFieldValues.Delete.route) }
            Self.record("GitHubContracts6.Repos.Issues.Labels.List.route", expected: 5) { Benchmark.consume(GitHubContracts6.Repos.Issues.Labels.List.route) }
            Self.record("GitHubContracts6.Repos.Issues.Labels.Create.route", expected: 4) { Benchmark.consume(GitHubContracts6.Repos.Issues.Labels.Create.route) }
            Self.record("GitHubContracts6.Repos.Issues.Labels.Replace.route", expected: 4) { Benchmark.consume(GitHubContracts6.Repos.Issues.Labels.Replace.route) }
            Self.record("GitHubContracts6.Repos.Issues.Labels.DeleteOwnerRepoIssueNumber.route", expected: 5) {
                Benchmark.consume(GitHubContracts6.Repos.Issues.Labels.DeleteOwnerRepoIssueNumber.route)
            }
            Self.record("GitHubContracts6.Repos.Issues.Labels.DeleteOwnerRepoIssueNumberName.route", expected: 5) {
                Benchmark.consume(GitHubContracts6.Repos.Issues.Labels.DeleteOwnerRepoIssueNumberName.route)
            }
            Self.record("GitHubContracts6.Repos.Issues.Lock.Replace.route", expected: 4) { Benchmark.consume(GitHubContracts6.Repos.Issues.Lock.Replace.route) }
            Self.record("GitHubContracts6.Repos.Issues.Lock.Delete.route", expected: 5) { Benchmark.consume(GitHubContracts6.Repos.Issues.Lock.Delete.route) }
            Self.record("GitHubContracts6.Repos.Issues.Parent.Get.route", expected: 5) { Benchmark.consume(GitHubContracts6.Repos.Issues.Parent.Get.route) }
            Self.record("GitHubContracts6.Repos.Issues.Reactions.List.route", expected: 5) { Benchmark.consume(GitHubContracts6.Repos.Issues.Reactions.List.route) }
            Self.record("GitHubContracts6.Repos.Issues.Reactions.Create.route", expected: 4) { Benchmark.consume(GitHubContracts6.Repos.Issues.Reactions.Create.route) }
            Self.record("GitHubContracts6.Repos.Issues.Reactions.Delete.route", expected: 5) { Benchmark.consume(GitHubContracts6.Repos.Issues.Reactions.Delete.route) }
            Self.record("GitHubContracts6.Repos.Issues.RelatesTo.List.route", expected: 5) { Benchmark.consume(GitHubContracts6.Repos.Issues.RelatesTo.List.route) }
            Self.record("GitHubContracts6.Repos.Issues.RelatesTo.Create.route", expected: 4) { Benchmark.consume(GitHubContracts6.Repos.Issues.RelatesTo.Create.route) }
            Self.record("GitHubContracts6.Repos.Issues.RelatesTo.Delete.route", expected: 5) { Benchmark.consume(GitHubContracts6.Repos.Issues.RelatesTo.Delete.route) }
            Self.record("GitHubContracts6.Repos.Issues.SubIssue.Delete.route", expected: 5) { Benchmark.consume(GitHubContracts6.Repos.Issues.SubIssue.Delete.route) }
            Self.record("GitHubContracts6.Repos.Issues.SubIssues.Priority.Update.route", expected: 4) { Benchmark.consume(GitHubContracts6.Repos.Issues.SubIssues.Priority.Update.route) }
            Self.record("GitHubContracts6.Repos.Issues.SubIssues.List.route", expected: 5) { Benchmark.consume(GitHubContracts6.Repos.Issues.SubIssues.List.route) }
            Self.record("GitHubContracts6.Repos.Issues.SubIssues.Create.route", expected: 4) { Benchmark.consume(GitHubContracts6.Repos.Issues.SubIssues.Create.route) }
            Self.record("GitHubContracts6.Repos.Issues.Suggestions.List.route", expected: 5) { Benchmark.consume(GitHubContracts6.Repos.Issues.Suggestions.List.route) }
            Self.record("GitHubContracts6.Repos.Issues.Suggestions.Approve.route", expected: 5) { Benchmark.consume(GitHubContracts6.Repos.Issues.Suggestions.Approve.route) }
        }

        @Test
        func `Routes 3`() {
            Self.record("GitHubContracts6.Repos.Issues.Suggestions.Dismiss.route", expected: 5) { Benchmark.consume(GitHubContracts6.Repos.Issues.Suggestions.Dismiss.route) }
            Self.record("GitHubContracts6.Repos.Issues.Timeline.List.route", expected: 5) { Benchmark.consume(GitHubContracts6.Repos.Issues.Timeline.List.route) }
            Self.record("GitHubContracts6.Repos.Issues.List.route", expected: 3) { Benchmark.consume(GitHubContracts6.Repos.Issues.List.route) }
            Self.record("GitHubContracts6.Repos.Issues.Create.route", expected: 3) { Benchmark.consume(GitHubContracts6.Repos.Issues.Create.route) }
            Self.record("GitHubContracts6.Repos.Issues.Get.route", expected: 4) { Benchmark.consume(GitHubContracts6.Repos.Issues.Get.route) }
            Self.record("GitHubContracts6.Repos.Issues.Update.route", expected: 3) { Benchmark.consume(GitHubContracts6.Repos.Issues.Update.route) }
            Self.record("GitHubContracts6.Repos.Keys.List.route", expected: 3) { Benchmark.consume(GitHubContracts6.Repos.Keys.List.route) }
            Self.record("GitHubContracts6.Repos.Keys.Create.route", expected: 3) { Benchmark.consume(GitHubContracts6.Repos.Keys.Create.route) }
            Self.record("GitHubContracts6.Repos.Keys.Get.route", expected: 3) { Benchmark.consume(GitHubContracts6.Repos.Keys.Get.route) }
            Self.record("GitHubContracts6.Repos.Keys.Delete.route", expected: 3) { Benchmark.consume(GitHubContracts6.Repos.Keys.Delete.route) }
            Self.record("GitHubContracts6.Repos.Labels.List.route", expected: 3) { Benchmark.consume(GitHubContracts6.Repos.Labels.List.route) }
            Self.record("GitHubContracts6.Repos.Labels.Create.route", expected: 3) { Benchmark.consume(GitHubContracts6.Repos.Labels.Create.route) }
            Self.record("GitHubContracts6.Repos.Labels.Get.route", expected: 3) { Benchmark.consume(GitHubContracts6.Repos.Labels.Get.route) }
            Self.record("GitHubContracts6.Repos.Labels.Update.route", expected: 3) { Benchmark.consume(GitHubContracts6.Repos.Labels.Update.route) }
            Self.record("GitHubContracts6.Repos.Labels.Delete.route", expected: 3) { Benchmark.consume(GitHubContracts6.Repos.Labels.Delete.route) }
            Self.record("GitHubContracts6.Repos.Languages.Get.route", expected: 3) { Benchmark.consume(GitHubContracts6.Repos.Languages.Get.route) }
            Self.record("GitHubContracts6.Repos.License.Get.route", expected: 3) { Benchmark.consume(GitHubContracts6.Repos.License.Get.route) }
            Self.record("GitHubContracts6.Repos.Milestones.Labels.List.route", expected: 4) { Benchmark.consume(GitHubContracts6.Repos.Milestones.Labels.List.route) }
            Self.record("GitHubContracts6.Repos.Milestones.List.route", expected: 3) { Benchmark.consume(GitHubContracts6.Repos.Milestones.List.route) }
            Self.record("GitHubContracts6.Repos.Milestones.Create.route", expected: 3) { Benchmark.consume(GitHubContracts6.Repos.Milestones.Create.route) }
            Self.record("GitHubContracts6.Repos.Milestones.Get.route", expected: 3) { Benchmark.consume(GitHubContracts6.Repos.Milestones.Get.route) }
            Self.record("GitHubContracts6.Repos.Milestones.Update.route", expected: 3) { Benchmark.consume(GitHubContracts6.Repos.Milestones.Update.route) }
            Self.record("GitHubContracts6.Repos.Milestones.Delete.route", expected: 3) { Benchmark.consume(GitHubContracts6.Repos.Milestones.Delete.route) }
            Self.record("GitHubContracts6.Repos.Notifications.List.route", expected: 3) { Benchmark.consume(GitHubContracts6.Repos.Notifications.List.route) }
            Self.record("GitHubContracts6.Repos.Notifications.Replace.route", expected: 3) { Benchmark.consume(GitHubContracts6.Repos.Notifications.Replace.route) }
            Self.record("GitHubContracts6.Repos.Pages.Builds.Latest.Get.route", expected: 3) { Benchmark.consume(GitHubContracts6.Repos.Pages.Builds.Latest.Get.route) }
            Self.record("GitHubContracts6.Repos.Pages.Builds.List.route", expected: 3) { Benchmark.consume(GitHubContracts6.Repos.Pages.Builds.List.route) }
            Self.record("GitHubContracts6.Repos.Pages.Builds.Create.route", expected: 3) { Benchmark.consume(GitHubContracts6.Repos.Pages.Builds.Create.route) }
            Self.record("GitHubContracts6.Repos.Pages.Builds.Get.route", expected: 4) { Benchmark.consume(GitHubContracts6.Repos.Pages.Builds.Get.route) }
            Self.record("GitHubContracts6.Repos.Pages.Deployments.Create.route", expected: 3) { Benchmark.consume(GitHubContracts6.Repos.Pages.Deployments.Create.route) }
            Self.record("GitHubContracts6.Repos.Pages.Deployments.Get.route", expected: 3) { Benchmark.consume(GitHubContracts6.Repos.Pages.Deployments.Get.route) }
            Self.record("GitHubContracts6.Repos.Pages.Deployments.Cancel.route", expected: 4) { Benchmark.consume(GitHubContracts6.Repos.Pages.Deployments.Cancel.route) }
            Self.record("GitHubContracts6.Repos.Pages.Health.Get.route", expected: 3) { Benchmark.consume(GitHubContracts6.Repos.Pages.Health.Get.route) }
            Self.record("GitHubContracts6.Repos.Pages.Get.route", expected: 3) { Benchmark.consume(GitHubContracts6.Repos.Pages.Get.route) }
            Self.record("GitHubContracts6.Repos.Pages.Create.route", expected: 3) { Benchmark.consume(GitHubContracts6.Repos.Pages.Create.route) }
            Self.record("GitHubContracts6.Repos.Pages.Replace.route", expected: 3) { Benchmark.consume(GitHubContracts6.Repos.Pages.Replace.route) }
            Self.record("GitHubContracts6.Repos.Pages.Delete.route", expected: 3) { Benchmark.consume(GitHubContracts6.Repos.Pages.Delete.route) }
        }
    }
#endif
