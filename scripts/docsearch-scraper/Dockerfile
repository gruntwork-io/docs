# Builds the DocSearch scraper that update-search-index.sh runs to fill the Algolia index behind the site's search.
# Algolia publishes no image for it, so this builds one from the scraper's source. The build context is
# https://github.com/algolia/docsearch-scraper at the commit update-search-index.sh pins.
#
# The scraper's own image also installs Chrome and Selenium. They are only used when the config sets js_render,
# which docsearch.json does not, so they are left out.
FROM python:3.6-slim

WORKDIR /root

ENV LC_ALL=C.UTF-8 \
    LANG=C.UTF-8 \
    PIP_NO_CACHE_DIR=1 \
    PIP_DISABLE_PIP_VERSION_CHECK=1

# Install the dependency versions pinned in the scraper's Pipfile.lock.
COPY Pipfile.lock .
RUN python -c "import json; packages = json.load(open('Pipfile.lock'))['default']; print('\n'.join(name + package['version'] for name, package in packages.items() if 'version' in package))" > requirements.txt \
    && pip install -r requirements.txt

COPY scraper/src ./src

ENTRYPOINT ["python", "-m", "src.index"]
