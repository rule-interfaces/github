#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import GitHub_API_Contracts_8
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("GitHubContracts8.Agents.Automations.List.route", expected: 2) { Benchmark.consume(GitHubContracts8.Agents.Automations.List.route) }
            Self.record("GitHubContracts8.Agents.Repos.AutomationTags.List.route", expected: 3) { Benchmark.consume(GitHubContracts8.Agents.Repos.AutomationTags.List.route) }
            Self.record("GitHubContracts8.Agents.Repos.AutomationTags.Create.route", expected: 3) { Benchmark.consume(GitHubContracts8.Agents.Repos.AutomationTags.Create.route) }
            Self.record("GitHubContracts8.Agents.Repos.AutomationTags.Get.route", expected: 3) { Benchmark.consume(GitHubContracts8.Agents.Repos.AutomationTags.Get.route) }
            Self.record("GitHubContracts8.Agents.Repos.AutomationTags.Update.route", expected: 3) { Benchmark.consume(GitHubContracts8.Agents.Repos.AutomationTags.Update.route) }
            Self.record("GitHubContracts8.Agents.Repos.AutomationTags.Delete.route", expected: 3) { Benchmark.consume(GitHubContracts8.Agents.Repos.AutomationTags.Delete.route) }
            Self.record("GitHubContracts8.Agents.Repos.Automations.AvailableTools.Get.route", expected: 3) { Benchmark.consume(GitHubContracts8.Agents.Repos.Automations.AvailableTools.Get.route) }
            Self.record("GitHubContracts8.Agents.Repos.Automations.AvailableTriggers.List.route", expected: 4) {
                Benchmark.consume(GitHubContracts8.Agents.Repos.Automations.AvailableTriggers.List.route)
            }
            Self.record("GitHubContracts8.Agents.Repos.Automations.Configuration.Get.route", expected: 3) { Benchmark.consume(GitHubContracts8.Agents.Repos.Automations.Configuration.Get.route) }
            Self.record("GitHubContracts8.Agents.Repos.Automations.Revisions.GetOwnerRepoAutomationIdQuery.route", expected: 4) {
                Benchmark.consume(GitHubContracts8.Agents.Repos.Automations.Revisions.GetOwnerRepoAutomationIdQuery.route)
            }
            Self.record("GitHubContracts8.Agents.Repos.Automations.Revisions.GetOwnerRepoAutomationIdRevisionId.route", expected: 4) {
                Benchmark.consume(GitHubContracts8.Agents.Repos.Automations.Revisions.GetOwnerRepoAutomationIdRevisionId.route)
            }
            Self.record("GitHubContracts8.Agents.Repos.Automations.Tags.Replace.route", expected: 4) { Benchmark.consume(GitHubContracts8.Agents.Repos.Automations.Tags.Replace.route) }
            Self.record("GitHubContracts8.Agents.Repos.Automations.Tags.Delete.route", expected: 4) { Benchmark.consume(GitHubContracts8.Agents.Repos.Automations.Tags.Delete.route) }
            Self.record("GitHubContracts8.Agents.Repos.Automations.Tasks.Get.route", expected: 4) { Benchmark.consume(GitHubContracts8.Agents.Repos.Automations.Tasks.Get.route) }
            Self.record("GitHubContracts8.Agents.Repos.Automations.Tasks.Create.route", expected: 4) { Benchmark.consume(GitHubContracts8.Agents.Repos.Automations.Tasks.Create.route) }
            Self.record("GitHubContracts8.Agents.Repos.Automations.List.route", expected: 3) { Benchmark.consume(GitHubContracts8.Agents.Repos.Automations.List.route) }
            Self.record("GitHubContracts8.Agents.Repos.Automations.Create.route", expected: 3) { Benchmark.consume(GitHubContracts8.Agents.Repos.Automations.Create.route) }
            Self.record("GitHubContracts8.Agents.Repos.Automations.Get.route", expected: 4) { Benchmark.consume(GitHubContracts8.Agents.Repos.Automations.Get.route) }
            Self.record("GitHubContracts8.Agents.Repos.Automations.Update.route", expected: 3) { Benchmark.consume(GitHubContracts8.Agents.Repos.Automations.Update.route) }
            Self.record("GitHubContracts8.Agents.Repos.Automations.Delete.route", expected: 3) { Benchmark.consume(GitHubContracts8.Agents.Repos.Automations.Delete.route) }
            Self.record("GitHubContracts8.Agents.Repos.Pulls.AgentMerge.Get.route", expected: 4) { Benchmark.consume(GitHubContracts8.Agents.Repos.Pulls.AgentMerge.Get.route) }
            Self.record("GitHubContracts8.Agents.Repos.Pulls.AgentMerge.Replace.route", expected: 4) { Benchmark.consume(GitHubContracts8.Agents.Repos.Pulls.AgentMerge.Replace.route) }
            Self.record("GitHubContracts8.Agents.Repos.Pulls.AgentMerge.Delete.route", expected: 4) { Benchmark.consume(GitHubContracts8.Agents.Repos.Pulls.AgentMerge.Delete.route) }
            Self.record("GitHubContracts8.Agents.Repos.Tasks.GetOwnerRepoQuery.route", expected: 3) { Benchmark.consume(GitHubContracts8.Agents.Repos.Tasks.GetOwnerRepoQuery.route) }
            Self.record("GitHubContracts8.Agents.Repos.Tasks.Create.route", expected: 3) { Benchmark.consume(GitHubContracts8.Agents.Repos.Tasks.Create.route) }
            Self.record("GitHubContracts8.Agents.Repos.Tasks.GetOwnerRepoTaskId.route", expected: 3) { Benchmark.consume(GitHubContracts8.Agents.Repos.Tasks.GetOwnerRepoTaskId.route) }
            Self.record("GitHubContracts8.Agents.Tasks.GetQuery.route", expected: 2) { Benchmark.consume(GitHubContracts8.Agents.Tasks.GetQuery.route) }
            Self.record("GitHubContracts8.Agents.Tasks.GetTaskId.route", expected: 2) { Benchmark.consume(GitHubContracts8.Agents.Tasks.GetTaskId.route) }
            Self.record("GitHubContracts8.App.Hook.Config.Get.route", expected: 2) { Benchmark.consume(GitHubContracts8.App.Hook.Config.Get.route) }
            Self.record("GitHubContracts8.App.Hook.Config.Update.route", expected: 2) { Benchmark.consume(GitHubContracts8.App.Hook.Config.Update.route) }
            Self.record("GitHubContracts8.App.Hook.Deliveries.List.route", expected: 2) { Benchmark.consume(GitHubContracts8.App.Hook.Deliveries.List.route) }
            Self.record("GitHubContracts8.App.Hook.Deliveries.Get.route", expected: 2) { Benchmark.consume(GitHubContracts8.App.Hook.Deliveries.Get.route) }
            Self.record("GitHubContracts8.App.Hook.Deliveries.Attempts.route", expected: 3) { Benchmark.consume(GitHubContracts8.App.Hook.Deliveries.Attempts.route) }
            Self.record("GitHubContracts8.App.InstallationRequests.List.route", expected: 3) { Benchmark.consume(GitHubContracts8.App.InstallationRequests.List.route) }
            Self.record("GitHubContracts8.App.Installations.Suspended.Replace.route", expected: 3) { Benchmark.consume(GitHubContracts8.App.Installations.Suspended.Replace.route) }
            Self.record("GitHubContracts8.App.Installations.Suspended.Delete.route", expected: 3) { Benchmark.consume(GitHubContracts8.App.Installations.Suspended.Delete.route) }
            Self.record("GitHubContracts8.App.Installations.List.route", expected: 2) { Benchmark.consume(GitHubContracts8.App.Installations.List.route) }
            Self.record("GitHubContracts8.App.Installations.Get.route", expected: 2) { Benchmark.consume(GitHubContracts8.App.Installations.Get.route) }
            Self.record("GitHubContracts8.App.Installations.Delete.route", expected: 2) { Benchmark.consume(GitHubContracts8.App.Installations.Delete.route) }
            Self.record("GitHubContracts8.App.Installations.AccessTokens.route", expected: 3) { Benchmark.consume(GitHubContracts8.App.Installations.AccessTokens.route) }
            Self.record("GitHubContracts8.App.Get.route", expected: 2) { Benchmark.consume(GitHubContracts8.App.Get.route) }
            Self.record("GitHubContracts8.AppManifests.Conversions.route", expected: 3) { Benchmark.consume(GitHubContracts8.AppManifests.Conversions.route) }
        }
    }
#endif
