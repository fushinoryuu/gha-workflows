# cdk-bootstrap-and-deploy

- Allows the user to run bootstrap on an account and deploy a list of stacks using CDK.
- Inputs:
  - stack-names - Comma-separated stack names.
  - aws-account-id - AWS account.
  - aws-region - AWS region.
  - run-bootstrap - Flag on whether or not to run the bootstrap step. Valid inputs are true or false, defaults to false.
  - context - Optional comma-separated CDK context values, passed to CDK as `-c` flags. For example, `stage=dev` or `stage=prod,otherKey=value`. Values can't contain commas.
- Prerequisites: this action doesn't set up AWS credentials or install dependencies, and it runs `npx cdk` from the repo root. Before it, the calling workflow needs to:
  - Configure AWS credentials, for example with `aws-actions/configure-aws-credentials`.
  - Install the project's dependencies, for example with `npm ci`.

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
          context: stage=dev
```
