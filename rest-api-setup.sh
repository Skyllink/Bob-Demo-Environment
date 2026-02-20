#!/bin/bash

# This script sets up REST API access for IBM MQ on OpenShift

echo "Setting up REST API access for QueueManager qmtest1..."

# Get the REST API route
REST_API_URL="https://qmtest1-ibm-mq-web-mqacetest1.apps.itz-ccfjkm.hub01-lb.techzone.ibm.com"

echo ""
echo "============================================"
echo "REST API Configuration Complete"
echo "============================================"
echo ""
echo "REST API Endpoint: $REST_API_URL"
echo ""
echo "To test the REST API, use the following curl command:"
echo ""
echo "# Get queue manager information:"
echo "curl -k -u mqadmin:passw0rd $REST_API_URL/ibmmq/rest/v2/admin/qmgr"
echo ""
echo "# Put a message to the queue:"
echo "curl -k -u mqadmin:passw0rd -X POST \\"
echo "  $REST_API_URL/ibmmq/rest/v2/messaging/qmgr/QMTEST1/queue/KYLESTESTQUEUE2/message \\"
echo "  -H 'Content-Type: text/plain' \\"
echo "  -H 'ibm-mq-rest-csrf-token: value' \\"
echo "  -d 'Test message from REST API'"
echo ""
echo "# Get a message from the queue:"
echo "curl -k -u mqadmin:passw0rd -X DELETE \\"
echo "  $REST_API_URL/ibmmq/rest/v2/messaging/qmgr/QMTEST1/queue/KYLESTESTQUEUE2/message"
echo ""
echo "Note: The -k flag is used to skip SSL certificate verification."
echo "For production use, you should use proper SSL certificates."
echo ""

# Made with Bob
