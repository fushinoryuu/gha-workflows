# get-jira-ticket

- Allows the user to extract the Jira ticket from the branch name.
- Inputs:
  - save-jira-ticket - Valid inputs are either true or false.

## Usage

```yaml
name: example-workflow-name

on: workflow_dispatch

jobs:
  example-job:
    runs-on: ubuntu-latest
    steps:
      - name: Destroy Storefront Stacks
        uses: fushinoryuu/gha-workflows/.github/actions/get-jira-ticket@main
        with:
          save-jira-ticket: true
```
