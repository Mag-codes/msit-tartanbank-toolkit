#!/bin/bash

operator_id=$(grep operator_id secrets/credentials.txt | cut -d' ' -f2)
passphrase=$(grep passphrase secrets/credentials.txt | cut -d' ' -f2)

hash=$(echo -n "$passphrase" | sha256sum | cut -d' ' -f1)

echo "operator_id: $operator_id" > secrets/operator.hash
echo "passphrase_hash: $hash" >> secrets/operator.hash

echo "Stored operator credential for $operator_id"
echo "Passphrase hash saved to secrets/operator.hash"
