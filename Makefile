.PHONY: check fmt validate test

check: fmt validate test

fmt:
	tofu fmt -check -recursive

validate:
	@set -e; for dir in before after; do \
		echo "== $$dir"; \
		tofu -chdir=$$dir init -input=false > /dev/null; \
		tofu -chdir=$$dir validate; \
	done

test:
	conftest verify --policy policy
	bash demo.sh
