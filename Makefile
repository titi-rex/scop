build_dir	= build

target		= scop

build:
	@echo $P building $(notdir $(target))
	@go build -o $(target) ./internal/

test:
	@echo $P running test
	@go tool gotestsum \
		--format=dots \
		-- \
		 ./...

run: build
	@echo $P run $(notdir $(target))
	@./$(target) ./resources/42.obj

tidy:
	@echo $P Tidying up!
	@go mod tidy

vendor:
	@echo $P Vendoring things
	@go mod vendor

clean:
	@echo $P cleanup
	@rm -rf $(build_dir)

fclean:
	@rm -f $(target)

re: clean build


P	= "\033[0;35m▶\033[0m"
.PHONY: build run test tidy vendor
