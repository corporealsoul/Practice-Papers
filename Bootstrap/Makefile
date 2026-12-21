SHELL := /bin/bash
DIR := $(CURDIR)

BOOTSTRAP_SCRIPT := $(DIR)/bootstrap.sh
ANSIBLE_SCRIPT := $(DIR)/ansible.sh
DOCKER_SCRIPT := $(DIR)/docker.sh

.PHONY: all bootstrap ansible docker
all: bootstrap ansible docker

bootstrap:
	@echo "==> [1/3] Running $(BOOTSTRAP_SCRIPT)"
	@test -x "$(BOOTSTRAP_SCRIPT)" || chmod +x "$(BOOTSTRAP_SCRIPT)"
	"$(BOOTSTRAP_SCRIPT)"

ansible:
	@echo "==> [2/3] Running $(ANSIBLE_SCRIPT)"
	@test -x "$(ANSIBLE_SCRIPT)" || chmod +x "$(ANSIBLE_SCRIPT)"
	"$(ANSIBLE_SCRIPT)"

docker:
        @echo "==> [3/3] Running $(DOCKER_SCRIPT)"
        @test -x "$(DOCKER_SCRIPT)" || chmod +x "$(DOCKER_SCRIPT)"
        "$(DOCKER_SCRIPT)"
