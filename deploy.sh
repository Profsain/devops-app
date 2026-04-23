#!/bin/bash

# Deployment script with error handling, multi-file support, and timestamp logging
set -euo pipefail

# Configuration
LOG_FILE="deploy.log"
DEPLOY_DIR="${DEPLOY_DIR:-.}"
TIMESTAMP=$(date '+%Y-%m-%d %H:%M:%S')

# Error handler
error_exit() {
    local line_num=$1
    local error_msg=$2
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] ERROR: $error_msg (line $line_num)" | tee -a "$LOG_FILE"
    exit 1
}

# Trap errors
trap 'error_exit ${LINENO} "An error occurred during deployment"' ERR

# Log function
log() {
    local message=$1
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] $message" | tee -a "$LOG_FILE"
}

# Validate files exist
validate_files() {
    local files=("$@")
    for file in "${files[@]}"; do
        if [[ ! -f "$file" ]]; then
            error_exit $LINENO "File not found: $file"
        fi
    done
}

# Deploy files
deploy_files() {
    local files=("$@")
    
    if [[ ${#files[@]} -eq 0 ]]; then
        error_exit $LINENO "No files specified for deployment"
    fi
    
    log "Starting deployment of ${#files[@]} file(s)..."
    
    # Validate all files before deployment
    validate_files "${files[@]}"
    log "All files validated successfully"
    
    # Deploy each file
    for file in "${files[@]}"; do
        log "Deploying: $file"
        
        # Simulate deployment process
        sleep 1
        
        # Verify file content
        if [[ -s "$file" ]]; then
            log "Successfully deployed: $file ($(stat -f%z "$file" 2>/dev/null || stat -c%s "$file" 2>/dev/null || echo "unknown") bytes)"
        else
            error_exit $LINENO "File is empty or unreadable: $file"
        fi
    done
}

# Main execution
main() {
    log "=========================================="
    log "Application Deployment Started"
    log "=========================================="
    
    # Check if files are provided as arguments
    if [[ $# -gt 0 ]]; then
        deploy_files "$@"
    else
        # Default files to deploy
        local default_files=("index.html" "about.html" "contact.html")
        deploy_files "${default_files[@]}"
    fi
    
    log "=========================================="
    log "Application deployed successfully!"
    log "=========================================="
}

# Run main function with all provided arguments
main "$@"