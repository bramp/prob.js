# Copyright 2026 Andrew Brampton
#
# Licensed under the Apache License, Version 2.0 (the "License");
# you may not use this file except in compliance with the License.
# You may obtain a copy of the License at
#
#      http://www.apache.org/licenses/LICENSE-2.0
#
# Unless required by applicable law or agreed to in writing, software
# distributed under the License is distributed on an "AS IS" BASIS,
# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
# See the License for the specific language governing permissions and
# limitations under the License.
#
################################################################################

.PHONY: all install format format-check analyze lint test test-ci fix upgrade check-upgrade site clean veryclean

# Disable implicit rules
.SUFFIXES:
MAKEFLAGS += --no-builtin-rules

NODE_MODULES := $(CURDIR)/node_modules/.bin

all: format-check analyze test

install:
	npm ci

clean:
	-rm -rf dist/*
	-rm -rf coverage
	-rm -rf build

veryclean: clean
	-rm -rf node_modules

format:
	npx prettier --write .

format-check:
	npx prettier --check .

analyze:
	npm run lint

lint: analyze

fix:
	npx eslint --fix .
	npx prettier --write .

upgrade:
	npm update

check-upgrade:
	npm outdated || true

test: dist/prob-min.js
	# Unminified (with coverage)
	npx c8 $(NODE_MODULES)/qunit \
		--require ./tests/setup.js \
		tests/prob-tests.js tests/import-tests.js tests/cli-tests.js

	# Minified (without coverage)
	$(NODE_MODULES)/qunit \
		--require ./tests/setup-min.js \
		tests/prob-tests.js tests/import-tests.js tests/cli-tests.js

	@echo [test] OK

test-ci: format-check analyze test

site: dist/prob-min.js
	@mkdir -p build/site
	cp site/index.html build/site/
	cp site/demo.js build/site/
	cp dist/prob-min.js build/site/
	cp node_modules/random-js/dist/random-js.umd.min.js build/site/random.min.js
	@echo [site] Built site in build/site/

dist/prob.js: prob.js
	$(eval VERSION := $(shell npx mversion | tail -n 1 | cut -d ' ' -f 2))
	$(eval YEAR := $(shell date +%Y))
	@mkdir -p dist
	echo "/* Prob.js $(VERSION) (c) $(YEAR) Andrew Brampton. License: Apache 2.0 */" > $@
	cat $< >> $@

dist/prob-min.js dist/prob-min.js.map: dist/prob.js
	@mkdir -p dist
	cd dist && \
	$(NODE_MODULES)/terser \
		prob.js \
		-o prob-min.js \
		--compress --mangle \
		--comments '/Prob.js/' \
		--source-map "url='prob-min.js.map',filename='prob-min.js.map'"
