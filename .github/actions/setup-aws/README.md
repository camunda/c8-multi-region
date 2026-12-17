# Setup AWS and tooling

## Description

Install the test tools and configure `AWS_PROFILE` with a short-lived AWS session.
The caller must grant `id-token: write` for GitHub OIDC. See
[Configure AWS CLI](https://github.com/camunda/camunda-deployment-references/blob/aecac59fee651e895540dfa51191812d73d7cdf0/.github/actions/aws-configure-cli/README.md).


## Inputs

| name | description | required | default |
| --- | --- | --- | --- |
| `secrets` | <p>Not used. Callers on other branches still pass it.</p> | `false` | `""` |
| `region` | <p>Region to use for the AWS Profile</p> | `false` | `eu-west-2` |


## Runs

This action is a `composite` action.

## Usage

```yaml
- uses: camunda/c8-multi-region/.github/actions/setup-aws@main
  with:
    secrets:
    # Not used. Callers on other branches still pass it.
    #
    # Required: false
    # Default: ""

    region:
    # Region to use for the AWS Profile
    #
    # Required: false
    # Default: eu-west-2
```
