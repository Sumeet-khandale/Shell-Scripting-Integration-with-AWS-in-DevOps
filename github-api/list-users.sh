#!/bin/bash

# GitHub API URL
API_URL="https://api.github.com"

# GitHub username and personal access token
USERNAME=$username
TOKEN=$token

# Repository owner and name from arguments
REPO_OWNER=$1
REPO_NAME=$2

# Function to make authenticated API GET requests
function github_api_get {
    local endpoint="$1"
    local url="${API_URL}/${endpoint}"

    # Send a GET request with token authentication
    curl -s -H "Authorization: token ${TOKEN}" "$url"
}

# Function to list users with read access to the repository
function list_users_with_read_access {
    local endpoint="repos/${REPO_OWNER}/${REPO_NAME}/collaborators"

    # Fetch the list of collaborators
    response="$(github_api_get "$endpoint")"

    # Handle errors (401, 403, etc.)
    if echo "$response" | jq -e '.message' >/dev/null 2>&1; then
        echo "❌ GitHub API error: $(echo "$response" | jq -r '.message')"
        exit 1
    fi

    collaborators="$(echo "$response" | jq -r '.[] | select(.permissions.pull == true) | .login')"

    if [[ -z "$collaborators" ]]; then
        echo "No users with read access found for ${REPO_OWNER}/${REPO_NAME}."
    else
        echo "✅ Users with read access to ${REPO_OWNER}/${REPO_NAME}:"
        echo "$collaborators"
    fi
}

# Main execution
echo "Listing users with read access to ${REPO_OWNER}/${REPO_NAME}..."
list_users_with_read_access

