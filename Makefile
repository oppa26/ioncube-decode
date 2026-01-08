.PHONY: build clean install all

BINARY=ioncube-decode
BUILD_DIR=build

build:
	go build -o $(BUILD_DIR)/$(BINARY) .

clean:
	rm -f $(BUILD_DIR)/$(BINARY) $(BUILD_DIR)/$(BINARY)-* $(BUILD_DIR)/$(BINARY).exe

install: build
	cp $(BUILD_DIR)/$(BINARY) /usr/local/bin/

linux:
	GOOS=linux GOARCH=amd64 go build -o $(BUILD_DIR)/$(BINARY)-linux .

windows:
	GOOS=windows GOARCH=amd64 go build -o $(BUILD_DIR)/$(BINARY).exe .

mac:
	GOOS=darwin GOARCH=amd64 go build -o $(BUILD_DIR)/$(BINARY)-mac .

all: linux windows mac
