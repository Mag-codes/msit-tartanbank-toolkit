#!/bin/bash

mkdir -p data reports src secrets

echo "Directories created or already exist:"
for dir in data reports src secrets; do
    echo "- $dir"
done

if [ -f data/transactions.csv ]; then
    echo "✓ transactions.csv found."
else
    echo "WARNING: data/transactions.csv was not found. Please add it to the data folder."
fi