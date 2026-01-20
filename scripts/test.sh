#!/bin/bash

echo "Running test..."
curl localhost:3000

RESPONSE=$(curl -s http://localhost:3000)
if echo "$RESPONSE" | grep -q "apples" && \
    echo "$RESPONSE" | grep -q "bananas" && \
    echo "$RESPONSE" | grep -q "oranges" && \
    echo "$RESPONSE" | grep -q "avocados"; then
echo "All words found! Test result: APPROVED"
else
echo "One or more words are missing! Test result: FAILED"
exit 1
fi

echo "test script fnished"