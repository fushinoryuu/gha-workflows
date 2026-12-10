# get-jira-ticket

- Allows the user to extract the Jira ticket from the branch name.
- Saves the ticket to the `JIRA_TICKET` env variable, which later steps in the same job can use.

## Usage

```yaml
name: example-workflow-name

on: workflow_dispatch

jobs:
  example-job:
    runs-on: ubuntu-latest
    steps:
      - name: Get Jira ticket
        uses: fushinoryuu/gha-workflows/.github/actions/get-jira-ticket@main
```
