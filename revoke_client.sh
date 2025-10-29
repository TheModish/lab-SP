#!/bin/bash
# revoke_client.sh
# Revokes the client certificate and verifies revocation

openssl ca -revoke keys/client.crt -config openssl.cnf
openssl ca -gencrl -out keys/crl.pem -config openssl.cnf

cat keys/ca.crt keys/crl.pem > keys/revoke_test_file.pem
openssl verify -CAfile keys/revoke_test_file.pem -crl_check keys/client.crt

rm keys/revoke_test_file.pem
echo "✅ Revocation check complete (expect to see certificate revoked above)."
