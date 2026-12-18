@{
    # ALM4Dataverse configuration for a Dataverse-independent CMR app repository.
    provider = 'GitHub'
    repository = 'rnwood/ALM4DataverseTest100Shared'
    ref = 'investigate/dataverse-optional'

    GitHubUseEnvironments = $true
    GitHubDeploymentPromotionMode = 'environment-approval'
    GitHubUseRepositoryVariablePrefix = $true
    GitHubUseImmutableWifSubject = $true

    requiresDataverse = $false
    cloud = 'public'

    cmrApps = @(
        @{
            key = 'portal'
            sourceNamePattern = '^ALM4D CMR Portal Source$'
            deploymentMode = 'source'
        }
    )

    branches = @{
        'main' = @{
            developmentEnvironment = 'Dev-main'
            deploymentEnvironments = @(
                'test'
            )
            scheduledAnalysisEnvironments = @(
                'test'
            )
            buildValidation = @{
                environmentName = ''
                baselineRelease = ''
            }
        }
    }
    runner = @{}
    organizationSettings = @{}
    orgDbOrgSettings = @{}
    powerPlatformSettings = @{}
    postDeployOrganizationSettings = @{}
    postDeployOrgDbOrgSettings = @{}
    postDeployPowerPlatformSettings = @{}

    solutionCheck = @{
        enabled = $false
    }
}
