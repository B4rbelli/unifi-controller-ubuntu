SHELL := /bin/bash

.PHONY: prepare install status

prepare:
	sudo ./scripts/01_prepare_server.sh

install:
	sudo ./scripts/02_install_unifi.sh

status:
	./scripts/90_services.sh status
