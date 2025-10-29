#!/bin/bash
# create_server.sh
# Creates and signs the server certificate with our CA

openssl req -nodes -new \
  -keyout keys/server.key -out keys/server.csr \
  -config openssl.cnf

openssl ca -days 3650 -out keys/server.crt \
  -in keys/server.csr -extensions server -config openssl.cnf

rm -f keys/*.old
echo "✅ Server certificate generated and signed."
