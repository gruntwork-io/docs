#!/bin/bash

set -e

readonly BASH_COMMONS_DIR="/opt/gruntwork/bash-commons"

if [[ ! -d "$BASH_COMMONS_DIR" ]]; then
  echo "ERROR: this script requires that bash-commons is installed in $BASH_COMMONS_DIR. See https://github.com/gruntwork-io/bash-commons for more info."
  exit 1
fi

source "$BASH_COMMONS_DIR/log.sh"
source "$BASH_COMMONS_DIR/assert.sh"

readonly ALGOLIA_APPLICATION_ID="7AWZHGNJE2"

function print_usage() {
  echo
  echo "Usage: update-search-index.sh [OPTIONS]"
  echo
  echo "This script will run a docker image containing an applicaation that will crawl the website specified in 'docsearch.json' and will upload the resulting index to Algolia."
  echo
  echo "Options:"
  echo
  echo -e "  --api-key\t\t\t[Required] The Algolia API key."
  echo -e "  --config\t\t\t[Optional] Path to 'docsearch.json'. Defaults to 'docsearch.json' in current folder."
  echo -e "  --index-prefix\t\t[Optional] The index prefix. Defaults to 'prod_docs_sourcer'."
  echo
  echo "Example:"
  echo
  echo "  update-search-index.sh \\"
  echo "    --api-key \"999c52aGb817fakeKEY5b692140f3999\" \\"
  echo "    --config \"docsearch.json\" \\"
}

function assert_envvar_not_empty() {
  local -r varname="$1"
  if [[ -z ${!varname} ]]; then
    echo "ERROR: this script requires that the $1 environment variable is set"
    exit 1
  fi
}

function index_docs() {
  local api_key
  local config="docsearch.json"
  # The --index-prefix option is not required. We set the default to the prod_docs_sourcer index.
  local index_prefix="prod_docs_sourcer"

  while [[ $# -gt 0 ]]; do
    local key="$1"

    case "$key" in
    --api-key)
      api_key="$2"
      shift
      ;;
    --config)
      config="$2"
      shift
      ;;
    --index-prefix)
      index_prefix="$2"
      shift
      ;;
    --help)
      pwd
      print_usage
      exit
      ;;
    *)
      log_error "Unrecognized argument: $key"
      print_usage
      exit 1
      ;;
    esac

    shift
  done

  #Verify parameters
  assert_not_empty "--api-key" "$api_key"

  echo "Updating search index with docs-sourcer using prefix: $index_prefix..."
  # Update Algolia index using docs-sourcer. This is the new method of indexing.
  # In order to add plugins to this list just space separate them.
  ALGOLIA_APP_ID="$ALGOLIA_APPLICATION_ID" ALGOLIA_API_KEY="$api_key" ALGOLIA_INDEX_PREFIX="$index_prefix" yarn regenerate --plugins docs-indexer module-catalog-api-index service-catalog-api-index

  # Update the Algolia index behind the site's search with the DocSearch scraper. Algolia publishes no image for
  # the scraper, so build one from its source at a pinned commit.
  local -r scraper_image="docsearch-scraper"
  local -r scraper_source="https://github.com/algolia/docsearch-scraper.git#70509a564fe76b34ab28a81189ee5abd99b1a440"
  docker build --tag "$scraper_image" --file - "$scraper_source" < "$(dirname "${BASH_SOURCE[0]}")/docsearch-scraper/Dockerfile"

  docker run \
    --env ALGOLIA_APP_ID="$ALGOLIA_APPLICATION_ID" \
    --env ALGOLIA_API_KEY="$api_key" \
    --env "CONFIG=$(cat $config | jq -r tostring)" \
    "$scraper_image"
}

index_docs "$@"
