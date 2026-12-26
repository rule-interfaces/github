#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import GitHub_API_Contracts_4
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("GitHubContracts4.Repos.Actions.Artifacts.List.route", expected: 3) { Benchmark.consume(GitHubContracts4.Repos.Actions.Artifacts.List.route) }
            Self.record("GitHubContracts4.Repos.Actions.Artifacts.GetOwnerRepoArtifactId.route", expected: 3) {
                Benchmark.consume(GitHubContracts4.Repos.Actions.Artifacts.GetOwnerRepoArtifactId.route)
            }
            Self.record("GitHubContracts4.Repos.Actions.Artifacts.Delete.route", expected: 3) { Benchmark.consume(GitHubContracts4.Repos.Actions.Artifacts.Delete.route) }
            Self.record("GitHubContracts4.Repos.Actions.Artifacts.GetOwnerRepoArtifactIdArchiveFormat.route", expected: 3) {
                Benchmark.consume(GitHubContracts4.Repos.Actions.Artifacts.GetOwnerRepoArtifactIdArchiveFormat.route)
            }
            Self.record("GitHubContracts4.Repos.Actions.Cache.RetentionLimit.Get.route", expected: 3) { Benchmark.consume(GitHubContracts4.Repos.Actions.Cache.RetentionLimit.Get.route) }
            Self.record("GitHubContracts4.Repos.Actions.Cache.RetentionLimit.Replace.route", expected: 3) { Benchmark.consume(GitHubContracts4.Repos.Actions.Cache.RetentionLimit.Replace.route) }
            Self.record("GitHubContracts4.Repos.Actions.Cache.StorageLimit.Get.route", expected: 3) { Benchmark.consume(GitHubContracts4.Repos.Actions.Cache.StorageLimit.Get.route) }
            Self.record("GitHubContracts4.Repos.Actions.Cache.StorageLimit.Replace.route", expected: 3) { Benchmark.consume(GitHubContracts4.Repos.Actions.Cache.StorageLimit.Replace.route) }
            Self.record("GitHubContracts4.Repos.Actions.Cache.Usage.Get.route", expected: 3) { Benchmark.consume(GitHubContracts4.Repos.Actions.Cache.Usage.Get.route) }
            Self.record("GitHubContracts4.Repos.Actions.Caches.List.route", expected: 3) { Benchmark.consume(GitHubContracts4.Repos.Actions.Caches.List.route) }
            Self.record("GitHubContracts4.Repos.Actions.Caches.DeleteOwnerRepoQuery.route", expected: 3) { Benchmark.consume(GitHubContracts4.Repos.Actions.Caches.DeleteOwnerRepoQuery.route) }
            Self.record("GitHubContracts4.Repos.Actions.Caches.DeleteOwnerRepoCacheId.route", expected: 3) { Benchmark.consume(GitHubContracts4.Repos.Actions.Caches.DeleteOwnerRepoCacheId.route) }
            Self.record("GitHubContracts4.Repos.Actions.ConcurrencyGroups.ListOwnerRepoQuery.route", expected: 4) {
                Benchmark.consume(GitHubContracts4.Repos.Actions.ConcurrencyGroups.ListOwnerRepoQuery.route)
            }
            Self.record("GitHubContracts4.Repos.Actions.ConcurrencyGroups.ListOwnerRepoConcurrencyGroupName.route", expected: 4) {
                Benchmark.consume(GitHubContracts4.Repos.Actions.ConcurrencyGroups.ListOwnerRepoConcurrencyGroupName.route)
            }
            Self.record("GitHubContracts4.Repos.Actions.Jobs.Logs.Get.route", expected: 4) { Benchmark.consume(GitHubContracts4.Repos.Actions.Jobs.Logs.Get.route) }
            Self.record("GitHubContracts4.Repos.Actions.Jobs.Steps.Logs.Get.route", expected: 5) { Benchmark.consume(GitHubContracts4.Repos.Actions.Jobs.Steps.Logs.Get.route) }
            Self.record("GitHubContracts4.Repos.Actions.Jobs.Get.route", expected: 3) { Benchmark.consume(GitHubContracts4.Repos.Actions.Jobs.Get.route) }
            Self.record("GitHubContracts4.Repos.Actions.Jobs.Rerun.route", expected: 4) { Benchmark.consume(GitHubContracts4.Repos.Actions.Jobs.Rerun.route) }
            Self.record("GitHubContracts4.Repos.Actions.Oidc.Customization.Sub.Get.route", expected: 3) { Benchmark.consume(GitHubContracts4.Repos.Actions.Oidc.Customization.Sub.Get.route) }
            Self.record("GitHubContracts4.Repos.Actions.Oidc.Customization.Sub.Replace.route", expected: 3) { Benchmark.consume(GitHubContracts4.Repos.Actions.Oidc.Customization.Sub.Replace.route) }
            Self.record("GitHubContracts4.Repos.Actions.OrganizationSecrets.List.route", expected: 4) { Benchmark.consume(GitHubContracts4.Repos.Actions.OrganizationSecrets.List.route) }
            Self.record("GitHubContracts4.Repos.Actions.OrganizationVariables.List.route", expected: 4) { Benchmark.consume(GitHubContracts4.Repos.Actions.OrganizationVariables.List.route) }
            Self.record("GitHubContracts4.Repos.Actions.Permissions.Access.Get.route", expected: 3) { Benchmark.consume(GitHubContracts4.Repos.Actions.Permissions.Access.Get.route) }
            Self.record("GitHubContracts4.Repos.Actions.Permissions.Access.Replace.route", expected: 3) { Benchmark.consume(GitHubContracts4.Repos.Actions.Permissions.Access.Replace.route) }
            Self.record("GitHubContracts4.Repos.Actions.Permissions.ArtifactAndLogRetention.Get.route", expected: 4) {
                Benchmark.consume(GitHubContracts4.Repos.Actions.Permissions.ArtifactAndLogRetention.Get.route)
            }
            Self.record("GitHubContracts4.Repos.Actions.Permissions.ArtifactAndLogRetention.Replace.route", expected: 4) {
                Benchmark.consume(GitHubContracts4.Repos.Actions.Permissions.ArtifactAndLogRetention.Replace.route)
            }
            Self.record("GitHubContracts4.Repos.Actions.Permissions.ForkPrContributorApproval.Get.route", expected: 4) {
                Benchmark.consume(GitHubContracts4.Repos.Actions.Permissions.ForkPrContributorApproval.Get.route)
            }
            Self.record("GitHubContracts4.Repos.Actions.Permissions.ForkPrContributorApproval.Replace.route", expected: 4) {
                Benchmark.consume(GitHubContracts4.Repos.Actions.Permissions.ForkPrContributorApproval.Replace.route)
            }
            Self.record("GitHubContracts4.Repos.Actions.Permissions.ForkPrWorkflowsPrivateRepos.Get.route", expected: 4) {
                Benchmark.consume(GitHubContracts4.Repos.Actions.Permissions.ForkPrWorkflowsPrivateRepos.Get.route)
            }
            Self.record("GitHubContracts4.Repos.Actions.Permissions.ForkPrWorkflowsPrivateRepos.Replace.route", expected: 4) {
                Benchmark.consume(GitHubContracts4.Repos.Actions.Permissions.ForkPrWorkflowsPrivateRepos.Replace.route)
            }
            Self.record("GitHubContracts4.Repos.Actions.Permissions.SelectedActions.Get.route", expected: 4) {
                Benchmark.consume(GitHubContracts4.Repos.Actions.Permissions.SelectedActions.Get.route)
            }
            Self.record("GitHubContracts4.Repos.Actions.Permissions.SelectedActions.Replace.route", expected: 4) {
                Benchmark.consume(GitHubContracts4.Repos.Actions.Permissions.SelectedActions.Replace.route)
            }
            Self.record("GitHubContracts4.Repos.Actions.Permissions.Workflow.Get.route", expected: 3) { Benchmark.consume(GitHubContracts4.Repos.Actions.Permissions.Workflow.Get.route) }
            Self.record("GitHubContracts4.Repos.Actions.Permissions.Workflow.Replace.route", expected: 3) { Benchmark.consume(GitHubContracts4.Repos.Actions.Permissions.Workflow.Replace.route) }
            Self.record("GitHubContracts4.Repos.Actions.Permissions.Get.route", expected: 3) { Benchmark.consume(GitHubContracts4.Repos.Actions.Permissions.Get.route) }
            Self.record("GitHubContracts4.Repos.Actions.Permissions.Replace.route", expected: 3) { Benchmark.consume(GitHubContracts4.Repos.Actions.Permissions.Replace.route) }
            Self.record("GitHubContracts4.Repos.Actions.Policies.List.route", expected: 3) { Benchmark.consume(GitHubContracts4.Repos.Actions.Policies.List.route) }
            Self.record("GitHubContracts4.Repos.Actions.Policies.Create.route", expected: 3) { Benchmark.consume(GitHubContracts4.Repos.Actions.Policies.Create.route) }
            Self.record("GitHubContracts4.Repos.Actions.Policies.Get.route", expected: 3) { Benchmark.consume(GitHubContracts4.Repos.Actions.Policies.Get.route) }
            Self.record("GitHubContracts4.Repos.Actions.Policies.Replace.route", expected: 3) { Benchmark.consume(GitHubContracts4.Repos.Actions.Policies.Replace.route) }
            Self.record("GitHubContracts4.Repos.Actions.Policies.Delete.route", expected: 3) { Benchmark.consume(GitHubContracts4.Repos.Actions.Policies.Delete.route) }
            Self.record("GitHubContracts4.Repos.Actions.Runners.Deprecations.Get.route", expected: 3) { Benchmark.consume(GitHubContracts4.Repos.Actions.Runners.Deprecations.Get.route) }
            Self.record("GitHubContracts4.Repos.Actions.Runners.Downloads.List.route", expected: 3) { Benchmark.consume(GitHubContracts4.Repos.Actions.Runners.Downloads.List.route) }
            Self.record("GitHubContracts4.Repos.Actions.Runners.GenerateJitconfig.Create.route", expected: 4) {
                Benchmark.consume(GitHubContracts4.Repos.Actions.Runners.GenerateJitconfig.Create.route)
            }
            Self.record("GitHubContracts4.Repos.Actions.Runners.RegistrationToken.Create.route", expected: 4) {
                Benchmark.consume(GitHubContracts4.Repos.Actions.Runners.RegistrationToken.Create.route)
            }
            Self.record("GitHubContracts4.Repos.Actions.Runners.RemoveToken.Create.route", expected: 3) { Benchmark.consume(GitHubContracts4.Repos.Actions.Runners.RemoveToken.Create.route) }
            Self.record("GitHubContracts4.Repos.Actions.Runners.Labels.List.route", expected: 5) { Benchmark.consume(GitHubContracts4.Repos.Actions.Runners.Labels.List.route) }
            Self.record("GitHubContracts4.Repos.Actions.Runners.Labels.Create.route", expected: 4) { Benchmark.consume(GitHubContracts4.Repos.Actions.Runners.Labels.Create.route) }
            Self.record("GitHubContracts4.Repos.Actions.Runners.Labels.Replace.route", expected: 4) { Benchmark.consume(GitHubContracts4.Repos.Actions.Runners.Labels.Replace.route) }
            Self.record("GitHubContracts4.Repos.Actions.Runners.Labels.DeleteOwnerRepoRunnerId.route", expected: 4) {
                Benchmark.consume(GitHubContracts4.Repos.Actions.Runners.Labels.DeleteOwnerRepoRunnerId.route)
            }
        }

        @Test
        func `Routes 2`() {
            Self.record("GitHubContracts4.Repos.Actions.Runners.Labels.DeleteOwnerRepoRunnerIdName.route", expected: 4) {
                Benchmark.consume(GitHubContracts4.Repos.Actions.Runners.Labels.DeleteOwnerRepoRunnerIdName.route)
            }
            Self.record("GitHubContracts4.Repos.Actions.Runners.List.route", expected: 3) { Benchmark.consume(GitHubContracts4.Repos.Actions.Runners.List.route) }
            Self.record("GitHubContracts4.Repos.Actions.Runners.Get.route", expected: 4) { Benchmark.consume(GitHubContracts4.Repos.Actions.Runners.Get.route) }
            Self.record("GitHubContracts4.Repos.Actions.Runners.Delete.route", expected: 3) { Benchmark.consume(GitHubContracts4.Repos.Actions.Runners.Delete.route) }
            Self.record("GitHubContracts4.Repos.Actions.Runs.Approvals.List.route", expected: 4) { Benchmark.consume(GitHubContracts4.Repos.Actions.Runs.Approvals.List.route) }
            Self.record("GitHubContracts4.Repos.Actions.Runs.Artifacts.List.route", expected: 4) { Benchmark.consume(GitHubContracts4.Repos.Actions.Runs.Artifacts.List.route) }
            Self.record("GitHubContracts4.Repos.Actions.Runs.Attempts.Jobs.List.route", expected: 5) { Benchmark.consume(GitHubContracts4.Repos.Actions.Runs.Attempts.Jobs.List.route) }
            Self.record("GitHubContracts4.Repos.Actions.Runs.Attempts.Logs.Get.route", expected: 5) { Benchmark.consume(GitHubContracts4.Repos.Actions.Runs.Attempts.Logs.Get.route) }
            Self.record("GitHubContracts4.Repos.Actions.Runs.Attempts.Get.route", expected: 4) { Benchmark.consume(GitHubContracts4.Repos.Actions.Runs.Attempts.Get.route) }
            Self.record("GitHubContracts4.Repos.Actions.Runs.ConcurrencyGroups.List.route", expected: 4) { Benchmark.consume(GitHubContracts4.Repos.Actions.Runs.ConcurrencyGroups.List.route) }
            Self.record("GitHubContracts4.Repos.Actions.Runs.Jobs.List.route", expected: 4) { Benchmark.consume(GitHubContracts4.Repos.Actions.Runs.Jobs.List.route) }
            Self.record("GitHubContracts4.Repos.Actions.Runs.Logs.Get.route", expected: 4) { Benchmark.consume(GitHubContracts4.Repos.Actions.Runs.Logs.Get.route) }
            Self.record("GitHubContracts4.Repos.Actions.Runs.Logs.Delete.route", expected: 4) { Benchmark.consume(GitHubContracts4.Repos.Actions.Runs.Logs.Delete.route) }
            Self.record("GitHubContracts4.Repos.Actions.Runs.PendingDeployments.List.route", expected: 4) { Benchmark.consume(GitHubContracts4.Repos.Actions.Runs.PendingDeployments.List.route) }
            Self.record("GitHubContracts4.Repos.Actions.Runs.PendingDeployments.Create.route", expected: 4) { Benchmark.consume(GitHubContracts4.Repos.Actions.Runs.PendingDeployments.Create.route) }
            Self.record("GitHubContracts4.Repos.Actions.Runs.Timing.Get.route", expected: 4) { Benchmark.consume(GitHubContracts4.Repos.Actions.Runs.Timing.Get.route) }
            Self.record("GitHubContracts4.Repos.Actions.Runs.List.route", expected: 3) { Benchmark.consume(GitHubContracts4.Repos.Actions.Runs.List.route) }
            Self.record("GitHubContracts4.Repos.Actions.Runs.Get.route", expected: 3) { Benchmark.consume(GitHubContracts4.Repos.Actions.Runs.Get.route) }
            Self.record("GitHubContracts4.Repos.Actions.Runs.Delete.route", expected: 3) { Benchmark.consume(GitHubContracts4.Repos.Actions.Runs.Delete.route) }
            Self.record("GitHubContracts4.Repos.Actions.Runs.Approve.route", expected: 4) { Benchmark.consume(GitHubContracts4.Repos.Actions.Runs.Approve.route) }
            Self.record("GitHubContracts4.Repos.Actions.Runs.Cancel.route", expected: 4) { Benchmark.consume(GitHubContracts4.Repos.Actions.Runs.Cancel.route) }
            Self.record("GitHubContracts4.Repos.Actions.Runs.DeploymentProtectionRule.route", expected: 4) { Benchmark.consume(GitHubContracts4.Repos.Actions.Runs.DeploymentProtectionRule.route) }
            Self.record("GitHubContracts4.Repos.Actions.Runs.ForceCancel.route", expected: 4) { Benchmark.consume(GitHubContracts4.Repos.Actions.Runs.ForceCancel.route) }
            Self.record("GitHubContracts4.Repos.Actions.Runs.Rerun.route", expected: 4) { Benchmark.consume(GitHubContracts4.Repos.Actions.Runs.Rerun.route) }
            Self.record("GitHubContracts4.Repos.Actions.Runs.RerunFailedJobs.route", expected: 4) { Benchmark.consume(GitHubContracts4.Repos.Actions.Runs.RerunFailedJobs.route) }
            Self.record("GitHubContracts4.Repos.Actions.Secrets.PublicKey.Get.route", expected: 3) { Benchmark.consume(GitHubContracts4.Repos.Actions.Secrets.PublicKey.Get.route) }
            Self.record("GitHubContracts4.Repos.Actions.Secrets.List.route", expected: 3) { Benchmark.consume(GitHubContracts4.Repos.Actions.Secrets.List.route) }
            Self.record("GitHubContracts4.Repos.Actions.Secrets.Get.route", expected: 4) { Benchmark.consume(GitHubContracts4.Repos.Actions.Secrets.Get.route) }
            Self.record("GitHubContracts4.Repos.Actions.Secrets.Replace.route", expected: 3) { Benchmark.consume(GitHubContracts4.Repos.Actions.Secrets.Replace.route) }
            Self.record("GitHubContracts4.Repos.Actions.Secrets.Delete.route", expected: 3) { Benchmark.consume(GitHubContracts4.Repos.Actions.Secrets.Delete.route) }
            Self.record("GitHubContracts4.Repos.Actions.Variables.List.route", expected: 3) { Benchmark.consume(GitHubContracts4.Repos.Actions.Variables.List.route) }
            Self.record("GitHubContracts4.Repos.Actions.Variables.Create.route", expected: 3) { Benchmark.consume(GitHubContracts4.Repos.Actions.Variables.Create.route) }
            Self.record("GitHubContracts4.Repos.Actions.Variables.Get.route", expected: 3) { Benchmark.consume(GitHubContracts4.Repos.Actions.Variables.Get.route) }
            Self.record("GitHubContracts4.Repos.Actions.Variables.Update.route", expected: 3) { Benchmark.consume(GitHubContracts4.Repos.Actions.Variables.Update.route) }
            Self.record("GitHubContracts4.Repos.Actions.Variables.Delete.route", expected: 3) { Benchmark.consume(GitHubContracts4.Repos.Actions.Variables.Delete.route) }
            Self.record("GitHubContracts4.Repos.Actions.Workflows.Disable.Replace.route", expected: 4) { Benchmark.consume(GitHubContracts4.Repos.Actions.Workflows.Disable.Replace.route) }
            Self.record("GitHubContracts4.Repos.Actions.Workflows.Enable.Replace.route", expected: 4) { Benchmark.consume(GitHubContracts4.Repos.Actions.Workflows.Enable.Replace.route) }
            Self.record("GitHubContracts4.Repos.Actions.Workflows.Runs.List.route", expected: 4) { Benchmark.consume(GitHubContracts4.Repos.Actions.Workflows.Runs.List.route) }
            Self.record("GitHubContracts4.Repos.Actions.Workflows.Timing.Get.route", expected: 4) { Benchmark.consume(GitHubContracts4.Repos.Actions.Workflows.Timing.Get.route) }
            Self.record("GitHubContracts4.Repos.Actions.Workflows.List.route", expected: 3) { Benchmark.consume(GitHubContracts4.Repos.Actions.Workflows.List.route) }
            Self.record("GitHubContracts4.Repos.Actions.Workflows.Get.route", expected: 3) { Benchmark.consume(GitHubContracts4.Repos.Actions.Workflows.Get.route) }
            Self.record("GitHubContracts4.Repos.Actions.Workflows.Dispatches.route", expected: 4) { Benchmark.consume(GitHubContracts4.Repos.Actions.Workflows.Dispatches.route) }
            Self.record("GitHubContracts4.Repos.Activity.List.route", expected: 3) { Benchmark.consume(GitHubContracts4.Repos.Activity.List.route) }
            Self.record("GitHubContracts4.Repos.Agents.OrganizationSecrets.List.route", expected: 4) { Benchmark.consume(GitHubContracts4.Repos.Agents.OrganizationSecrets.List.route) }
            Self.record("GitHubContracts4.Repos.Agents.OrganizationVariables.List.route", expected: 4) { Benchmark.consume(GitHubContracts4.Repos.Agents.OrganizationVariables.List.route) }
            Self.record("GitHubContracts4.Repos.Agents.Secrets.PublicKey.Get.route", expected: 3) { Benchmark.consume(GitHubContracts4.Repos.Agents.Secrets.PublicKey.Get.route) }
            Self.record("GitHubContracts4.Repos.Agents.Secrets.List.route", expected: 3) { Benchmark.consume(GitHubContracts4.Repos.Agents.Secrets.List.route) }
            Self.record("GitHubContracts4.Repos.Agents.Secrets.Get.route", expected: 4) { Benchmark.consume(GitHubContracts4.Repos.Agents.Secrets.Get.route) }
            Self.record("GitHubContracts4.Repos.Agents.Secrets.Replace.route", expected: 3) { Benchmark.consume(GitHubContracts4.Repos.Agents.Secrets.Replace.route) }
            Self.record("GitHubContracts4.Repos.Agents.Secrets.Delete.route", expected: 3) { Benchmark.consume(GitHubContracts4.Repos.Agents.Secrets.Delete.route) }
        }

        @Test
        func `Routes 3`() {
            Self.record("GitHubContracts4.Repos.Agents.Variables.List.route", expected: 3) { Benchmark.consume(GitHubContracts4.Repos.Agents.Variables.List.route) }
            Self.record("GitHubContracts4.Repos.Agents.Variables.Create.route", expected: 3) { Benchmark.consume(GitHubContracts4.Repos.Agents.Variables.Create.route) }
            Self.record("GitHubContracts4.Repos.Agents.Variables.Get.route", expected: 3) { Benchmark.consume(GitHubContracts4.Repos.Agents.Variables.Get.route) }
            Self.record("GitHubContracts4.Repos.Agents.Variables.Update.route", expected: 3) { Benchmark.consume(GitHubContracts4.Repos.Agents.Variables.Update.route) }
            Self.record("GitHubContracts4.Repos.Agents.Variables.Delete.route", expected: 3) { Benchmark.consume(GitHubContracts4.Repos.Agents.Variables.Delete.route) }
            Self.record("GitHubContracts4.Repos.Assignees.List.route", expected: 3) { Benchmark.consume(GitHubContracts4.Repos.Assignees.List.route) }
            Self.record("GitHubContracts4.Repos.Assignees.Get.route", expected: 3) { Benchmark.consume(GitHubContracts4.Repos.Assignees.Get.route) }
            Self.record("GitHubContracts4.Repos.Attestations.Create.route", expected: 3) { Benchmark.consume(GitHubContracts4.Repos.Attestations.Create.route) }
            Self.record("GitHubContracts4.Repos.Attestations.Get.route", expected: 3) { Benchmark.consume(GitHubContracts4.Repos.Attestations.Get.route) }
            Self.record("GitHubContracts4.Repos.Autolinks.List.route", expected: 3) { Benchmark.consume(GitHubContracts4.Repos.Autolinks.List.route) }
            Self.record("GitHubContracts4.Repos.Autolinks.Create.route", expected: 3) { Benchmark.consume(GitHubContracts4.Repos.Autolinks.Create.route) }
            Self.record("GitHubContracts4.Repos.Autolinks.Get.route", expected: 3) { Benchmark.consume(GitHubContracts4.Repos.Autolinks.Get.route) }
            Self.record("GitHubContracts4.Repos.Autolinks.Delete.route", expected: 3) { Benchmark.consume(GitHubContracts4.Repos.Autolinks.Delete.route) }
            Self.record("GitHubContracts4.Repos.AutomatedSecurityFixes.Get.route", expected: 3) { Benchmark.consume(GitHubContracts4.Repos.AutomatedSecurityFixes.Get.route) }
            Self.record("GitHubContracts4.Repos.AutomatedSecurityFixes.Replace.route", expected: 3) { Benchmark.consume(GitHubContracts4.Repos.AutomatedSecurityFixes.Replace.route) }
            Self.record("GitHubContracts4.Repos.AutomatedSecurityFixes.Delete.route", expected: 3) { Benchmark.consume(GitHubContracts4.Repos.AutomatedSecurityFixes.Delete.route) }
            Self.record("GitHubContracts4.Repos.Branches.Protection.EnforceAdmins.Get.route", expected: 4) { Benchmark.consume(GitHubContracts4.Repos.Branches.Protection.EnforceAdmins.Get.route) }
            Self.record("GitHubContracts4.Repos.Branches.Protection.EnforceAdmins.Create.route", expected: 4) {
                Benchmark.consume(GitHubContracts4.Repos.Branches.Protection.EnforceAdmins.Create.route)
            }
            Self.record("GitHubContracts4.Repos.Branches.Protection.EnforceAdmins.Delete.route", expected: 4) {
                Benchmark.consume(GitHubContracts4.Repos.Branches.Protection.EnforceAdmins.Delete.route)
            }
            Self.record("GitHubContracts4.Repos.Branches.Protection.RequiredPullRequestReviews.Get.route", expected: 5) {
                Benchmark.consume(GitHubContracts4.Repos.Branches.Protection.RequiredPullRequestReviews.Get.route)
            }
            Self.record("GitHubContracts4.Repos.Branches.Protection.RequiredPullRequestReviews.Update.route", expected: 5) {
                Benchmark.consume(GitHubContracts4.Repos.Branches.Protection.RequiredPullRequestReviews.Update.route)
            }
            Self.record("GitHubContracts4.Repos.Branches.Protection.RequiredPullRequestReviews.Delete.route", expected: 5) {
                Benchmark.consume(GitHubContracts4.Repos.Branches.Protection.RequiredPullRequestReviews.Delete.route)
            }
            Self.record("GitHubContracts4.Repos.Branches.Protection.RequiredSignatures.Get.route", expected: 5) {
                Benchmark.consume(GitHubContracts4.Repos.Branches.Protection.RequiredSignatures.Get.route)
            }
            Self.record("GitHubContracts4.Repos.Branches.Protection.RequiredSignatures.Create.route", expected: 5) {
                Benchmark.consume(GitHubContracts4.Repos.Branches.Protection.RequiredSignatures.Create.route)
            }
            Self.record("GitHubContracts4.Repos.Branches.Protection.RequiredSignatures.Delete.route", expected: 5) {
                Benchmark.consume(GitHubContracts4.Repos.Branches.Protection.RequiredSignatures.Delete.route)
            }
            Self.record("GitHubContracts4.Repos.Branches.Protection.RequiredStatusChecks.Contexts.List.route", expected: 5) {
                Benchmark.consume(GitHubContracts4.Repos.Branches.Protection.RequiredStatusChecks.Contexts.List.route)
            }
            Self.record("GitHubContracts4.Repos.Branches.Protection.RequiredStatusChecks.Contexts.Create.route", expected: 5) {
                Benchmark.consume(GitHubContracts4.Repos.Branches.Protection.RequiredStatusChecks.Contexts.Create.route)
            }
            Self.record("GitHubContracts4.Repos.Branches.Protection.RequiredStatusChecks.Contexts.Replace.route", expected: 5) {
                Benchmark.consume(GitHubContracts4.Repos.Branches.Protection.RequiredStatusChecks.Contexts.Replace.route)
            }
            Self.record("GitHubContracts4.Repos.Branches.Protection.RequiredStatusChecks.Contexts.Delete.route", expected: 5) {
                Benchmark.consume(GitHubContracts4.Repos.Branches.Protection.RequiredStatusChecks.Contexts.Delete.route)
            }
            Self.record("GitHubContracts4.Repos.Branches.Protection.RequiredStatusChecks.Get.route", expected: 5) {
                Benchmark.consume(GitHubContracts4.Repos.Branches.Protection.RequiredStatusChecks.Get.route)
            }
            Self.record("GitHubContracts4.Repos.Branches.Protection.RequiredStatusChecks.Update.route", expected: 5) {
                Benchmark.consume(GitHubContracts4.Repos.Branches.Protection.RequiredStatusChecks.Update.route)
            }
            Self.record("GitHubContracts4.Repos.Branches.Protection.RequiredStatusChecks.Delete.route", expected: 5) {
                Benchmark.consume(GitHubContracts4.Repos.Branches.Protection.RequiredStatusChecks.Delete.route)
            }
            Self.record("GitHubContracts4.Repos.Branches.Protection.Restrictions.Apps.List.route", expected: 4) {
                Benchmark.consume(GitHubContracts4.Repos.Branches.Protection.Restrictions.Apps.List.route)
            }
            Self.record("GitHubContracts4.Repos.Branches.Protection.Restrictions.Apps.Create.route", expected: 4) {
                Benchmark.consume(GitHubContracts4.Repos.Branches.Protection.Restrictions.Apps.Create.route)
            }
            Self.record("GitHubContracts4.Repos.Branches.Protection.Restrictions.Apps.Replace.route", expected: 4) {
                Benchmark.consume(GitHubContracts4.Repos.Branches.Protection.Restrictions.Apps.Replace.route)
            }
            Self.record("GitHubContracts4.Repos.Branches.Protection.Restrictions.Apps.Delete.route", expected: 4) {
                Benchmark.consume(GitHubContracts4.Repos.Branches.Protection.Restrictions.Apps.Delete.route)
            }
            Self.record("GitHubContracts4.Repos.Branches.Protection.Restrictions.Teams.List.route", expected: 4) {
                Benchmark.consume(GitHubContracts4.Repos.Branches.Protection.Restrictions.Teams.List.route)
            }
            Self.record("GitHubContracts4.Repos.Branches.Protection.Restrictions.Teams.Create.route", expected: 4) {
                Benchmark.consume(GitHubContracts4.Repos.Branches.Protection.Restrictions.Teams.Create.route)
            }
            Self.record("GitHubContracts4.Repos.Branches.Protection.Restrictions.Teams.Replace.route", expected: 4) {
                Benchmark.consume(GitHubContracts4.Repos.Branches.Protection.Restrictions.Teams.Replace.route)
            }
            Self.record("GitHubContracts4.Repos.Branches.Protection.Restrictions.Teams.Delete.route", expected: 4) {
                Benchmark.consume(GitHubContracts4.Repos.Branches.Protection.Restrictions.Teams.Delete.route)
            }
            Self.record("GitHubContracts4.Repos.Branches.Protection.Restrictions.Users.List.route", expected: 4) {
                Benchmark.consume(GitHubContracts4.Repos.Branches.Protection.Restrictions.Users.List.route)
            }
            Self.record("GitHubContracts4.Repos.Branches.Protection.Restrictions.Users.Create.route", expected: 4) {
                Benchmark.consume(GitHubContracts4.Repos.Branches.Protection.Restrictions.Users.Create.route)
            }
            Self.record("GitHubContracts4.Repos.Branches.Protection.Restrictions.Users.Replace.route", expected: 4) {
                Benchmark.consume(GitHubContracts4.Repos.Branches.Protection.Restrictions.Users.Replace.route)
            }
            Self.record("GitHubContracts4.Repos.Branches.Protection.Restrictions.Users.Delete.route", expected: 4) {
                Benchmark.consume(GitHubContracts4.Repos.Branches.Protection.Restrictions.Users.Delete.route)
            }
            Self.record("GitHubContracts4.Repos.Branches.Protection.Restrictions.Get.route", expected: 4) { Benchmark.consume(GitHubContracts4.Repos.Branches.Protection.Restrictions.Get.route) }
            Self.record("GitHubContracts4.Repos.Branches.Protection.Restrictions.Delete.route", expected: 4) {
                Benchmark.consume(GitHubContracts4.Repos.Branches.Protection.Restrictions.Delete.route)
            }
            Self.record("GitHubContracts4.Repos.Branches.Protection.Get.route", expected: 4) { Benchmark.consume(GitHubContracts4.Repos.Branches.Protection.Get.route) }
            Self.record("GitHubContracts4.Repos.Branches.Protection.Replace.route", expected: 4) { Benchmark.consume(GitHubContracts4.Repos.Branches.Protection.Replace.route) }
            Self.record("GitHubContracts4.Repos.Branches.Protection.Delete.route", expected: 4) { Benchmark.consume(GitHubContracts4.Repos.Branches.Protection.Delete.route) }
            Self.record("GitHubContracts4.Repos.Branches.List.route", expected: 3) { Benchmark.consume(GitHubContracts4.Repos.Branches.List.route) }
        }

        @Test
        func `Routes 4`() {
            Self.record("GitHubContracts4.Repos.Branches.Get.route", expected: 3) { Benchmark.consume(GitHubContracts4.Repos.Branches.Get.route) }
            Self.record("GitHubContracts4.Repos.Branches.Rename.route", expected: 4) { Benchmark.consume(GitHubContracts4.Repos.Branches.Rename.route) }
        }
    }
#endif
