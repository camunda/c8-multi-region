# Setup AWS and tooling

## Description

A composite action to deduplicate the code.
It's setting up the AWS CLI, the AWS profile, and minium tooling for Go and Terraform.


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
