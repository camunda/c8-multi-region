#!/bin/bash

set -e

create_namespace() {
    local context=$1
    local namespace=$2
    kubectl --context "$context" create namespace "$namespace" --dry-run=client -o yaml | kubectl --context "$context" apply -f -
}

create_secret() {
    local context=$1
    local namespace=$2
    local secret_name=$3
    local access_key=$4
    local secret_access_key=$5
    local session_token=$6
    set -- --from-literal=S3_ACCESS_KEY="$access_key" --from-literal=S3_SECRET_KEY="$secret_access_key"
    if [ -n "$session_token" ]; then
        set -- "$@" --from-literal=S3_SESSION_TOKEN="$session_token"
    fi
    kubectl --context "$context" -n "$namespace" delete secret "$secret_name" --ignore-not-found
    kubectl --context "$context" -n "$namespace" create secret generic "$secret_name" "$@"
}

if [ -z "$AWS_ACCESS_KEY_ES" ]; then
    echo "Error: AWS_ACCESS_KEY_ES environment variable is not set."
    exit 1
fi

if [ -z "$AWS_SECRET_ACCESS_KEY_ES" ]; then
    echo "Error: AWS_SECRET_ACCESS_KEY_ES environment variable is not set."
    exit 1
fi

create_namespace "$CLUSTER_0" "$CAMUNDA_NAMESPACE_0"
create_namespace "$CLUSTER_1" "$CAMUNDA_NAMESPACE_1"

create_secret "$CLUSTER_0" "$CAMUNDA_NAMESPACE_0" "elasticsearch-env-secret" "$AWS_ACCESS_KEY_ES" "$AWS_SECRET_ACCESS_KEY_ES" "${AWS_SESSION_TOKEN_ES:-}"
create_secret "$CLUSTER_1" "$CAMUNDA_NAMESPACE_1" "elasticsearch-env-secret" "$AWS_ACCESS_KEY_ES" "$AWS_SECRET_ACCESS_KEY_ES" "${AWS_SESSION_TOKEN_ES:-}"
