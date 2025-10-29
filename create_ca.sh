#!/bin/bash
# create_ca.sh
# Creates the Certificate Authority (CA) certificate and key

openssl req -days 3650 -nodes -new -x509 \
  -keyout keys/ca.key -out keys/ca.crt \
  -config openssl.cnf
