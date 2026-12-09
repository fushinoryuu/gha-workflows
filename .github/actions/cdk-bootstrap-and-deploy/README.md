# cdk-bootstrap-and-deploy

- Allows the user to run bootstrap on an account and deploy a list of stacks using CDK.
- Inputs:
  - stack-names - Comma-separated stack names.
  - aws-account-id - AWS account.
  - aws-region - AWS region.
  - run-bootstrap - Flag on wether or not to run the bootstrap step. Valid inputs are true or false, defaults to false.

## Usage

```yaml
name: example-workflow-name

on: workflow_dispatch

jobs:
  example-job:
    runs-on: ubuntu-latest
    steps:
      - name: Deploy Storefront Stacks
        uses: fushinoryuu/gha-workflows/.github/actions/cdk-bootstrap-and-deploy@main
        with:
          stack-names: db,orders
          aws-account-id: ${{ secrets.AWS_ACCOUNT_ID }}
          aws-region: us-west-2
          run-bootstrap: true
```
