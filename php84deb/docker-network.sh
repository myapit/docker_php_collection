#!/bin/bash
docker network create --driver bridge --subnet=10.10.20.0/24 --gateway=10.10.20.1 my-network
