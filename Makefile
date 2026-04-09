SUBMODULES := goeventsource inmemory pgx opentelemetry example-banking

.PHONY: cross-commit cross-push cross-status test update

ifndef MESSAGE
cross-commit:
	$(error MESSAGE is required. Usage: MESSAGE="feat: my change" make cross-commit)
else
cross-commit:
	@for mod in $(SUBMODULES); do \
		if [ -n "$$(cd $$mod && git status --porcelain)" ]; then \
			echo "==> $$mod: committing..."; \
			(cd $$mod && git add -A && git commit -m "$(MESSAGE)"); \
		else \
			echo "==> $$mod: clean, skipping."; \
		fi; \
	done
endif

cross-push:
	@for mod in $(SUBMODULES); do \
		echo "==> $$mod: pushing..."; \
		(cd $$mod && git push); \
	done

cross-status:
	@for mod in $(SUBMODULES); do \
		echo "==> $$mod:"; \
		(cd $$mod && git status -s); \
	done

test:
	go test ./goeventsource/... ./inmemory/... ./opentelemetry/... ./pgx/... ./example-banking/...

update:
	git submodule update --remote --merge
