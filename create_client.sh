#!/bin/bash
# create_client.sh
# Creates and signs the client certificate with our CA

openssl req -nodes -new \
  -keyout keys/client.key -out keys/client.csr \
  -config openssl.cnf

openssl ca -days 3650 -out keys/client.crt \
  -in keys/client.csr -config openssl.cnf

rm -f keys/*.old
echo "✅ Client certificate generated and signed."
