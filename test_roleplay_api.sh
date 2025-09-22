#!/bin/bash

# Test script for Roleplay API endpoint
# Base URL with ngrok
BASE_URL="https://306091ea445c.ngrok-free.app"

echo "🧪 Testing Roleplay API Endpoint"
echo "📍 Base URL: $BASE_URL"
echo "=================================="

# Test 1: Get roleplay by content item ID 4
echo ""
echo "🎯 Test 1: Fetching roleplay for content item ID 4"
echo "URL: $BASE_URL/roleplay?contentItemId=4"
echo ""

curl -X GET "$BASE_URL/roleplay?contentItemId=4" \
  -H "Content-Type: application/json" \
  -H "ngrok-skip-browser-warning: true" \
  -w "\nHTTP Status: %{http_code}\nTotal time: %{time_total}s\n" \
  -s

echo ""
echo "=================================="

# Test 2: Get roleplay by content item ID 1
echo ""
echo "🎯 Test 2: Fetching roleplay for content item ID 1"
echo "URL: $BASE_URL/roleplay?contentItemId=1"
echo ""

curl -X GET "$BASE_URL/roleplay?contentItemId=1" \
  -H "Content-Type: application/json" \
  -H "ngrok-skip-browser-warning: true" \
  -w "\nHTTP Status: %{http_code}\nTotal time: %{time_total}s\n" \
  -s

echo ""
echo "=================================="

# Test 3: Get roleplay by content item ID 2
echo ""
echo "🎯 Test 3: Fetching roleplay for content item ID 2"
echo "URL: $BASE_URL/roleplay?contentItemId=2"
echo ""

curl -X GET "$BASE_URL/roleplay?contentItemId=2" \
  -H "Content-Type: application/json" \
  -H "ngrok-skip-browser-warning: true" \
  -w "\nHTTP Status: %{http_code}\nTotal time: %{time_total}s\n" \
  -s

echo ""
echo "=================================="

# Test 4: Get all programs (to test general API connectivity)
echo ""
echo "🎯 Test 4: Fetching all programs (connectivity test)"
echo "URL: $BASE_URL/programs"
echo ""

curl -X GET "$BASE_URL/programs" \
  -H "Content-Type: application/json" \
  -H "ngrok-skip-browser-warning: true" \
  -w "\nHTTP Status: %{http_code}\nTotal time: %{time_total}s\n" \
  -s

echo ""
echo "=================================="

# Test 5: Get level content for level 1
echo ""
echo "🎯 Test 5: Fetching level 1 content"
echo "URL: $BASE_URL/level/1/content"
echo ""

curl -X GET "$BASE_URL/level/1/content" \
  -H "Content-Type: application/json" \
  -H "ngrok-skip-browser-warning: true" \
  -w "\nHTTP Status: %{http_code}\nTotal time: %{time_total}s\n" \
  -s

echo ""
echo "✅ API testing completed!"
echo ""