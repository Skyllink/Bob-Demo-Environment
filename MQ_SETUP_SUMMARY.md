# IBM MQ on OpenShift - Setup Summary

## Environment Details

- **OpenShift Cluster**: https://console-openshift-console.apps.itz-ccfjkm.hub01-lb.techzone.ibm.com
- **Project/Namespace**: mqacetest1
- **Queue Manager Name**: QMTEST1 (qmtest1)
- **Queue Name**: KYLESTESTQUEUE2

## Configuration

### Queue Manager Features
✅ **TLS Encryption**: Enabled with self-signed certificates
✅ **Native High Availability**: 3 replicas configured
✅ **Persistent Storage**: Enabled for queue manager data, persisted data, and recovery logs

### Deployment Status
- QueueManager Phase: Running
- Active Pod: qmtest1-ibm-mq-1 (1/1 Ready)
- Replica Pods: qmtest1-ibm-mq-0, qmtest1-ibm-mq-2 (standby)

## Access Information

### MQ Web Console
- **URL**: https://qmtest1-ibm-mq-web-mqacetest1.apps.itz-ccfjkm.hub01-lb.techzone.ibm.com/ibmmq/console/
- **Authentication**: The web console uses built-in authentication. Default admin user is typically 'admin' with a generated password.

### REST API Endpoint
- **Base URL**: https://qmtest1-ibm-mq-web-mqacetest1.apps.itz-ccfjkm.hub01-lb.techzone.ibm.com

### MQ Channel Connection
- **Route**: qmtest1-ibm-mq-qm-mqacetest1.apps.itz-ccfjkm.hub01-lb.techzone.ibm.com
- **Port**: 1414
- **Channel**: REST.SVRCONN (configured)

## REST API Usage Examples

### 1. Get Queue Manager Information
```bash
curl -k https://qmtest1-ibm-mq-web-mqacetest1.apps.itz-ccfjkm.hub01-lb.techzone.ibm.com/ibmmq/rest/v2/admin/qmgr
```

### 2. Put a Message to Queue
```bash
curl -k -X POST \
  https://qmtest1-ibm-mq-web-mqacetest1.apps.itz-ccfjkm.hub01-lb.techzone.ibm.com/ibmmq/rest/v2/messaging/qmgr/QMTEST1/queue/KYLESTESTQUEUE2/message \
  -H 'Content-Type: text/plain' \
  -H 'ibm-mq-rest-csrf-token: value' \
  -d 'Test message from REST API'
```

### 3. Get a Message from Queue
```bash
curl -k -X DELETE \
  https://qmtest1-ibm-mq-web-mqacetest1.apps.itz-ccfjkm.hub01-lb.techzone.ibm.com/ibmmq/rest/v2/messaging/qmgr/QMTEST1/queue/KYLESTESTQUEUE2/message
```

### 4. Get Queue Details
```bash
curl -k https://qmtest1-ibm-mq-web-mqacetest1.apps.itz-ccfjkm.hub01-lb.techzone.ibm.com/ibmmq/rest/v2/admin/qmgr/QMTEST1/queue/KYLESTESTQUEUE2
```

## Authentication Notes

The IBM MQ REST API on OpenShift uses the MQ web console's authentication mechanism. By default:
- The web console creates an admin user
- Authentication can be configured via LDAP or local OS users
- For development/testing, you can access the console to manage users

To find the admin password, check the MQ web console or OpenShift secrets.

## Files Created

1. **qmtest1-queuemanager.yaml** - QueueManager configuration with TLS, HA, and persistent storage
2. **kylestestqueue.yaml** - Queue definition (note: Queue CRD not available, created via MQSC)
3. **rest-api-setup.sh** - REST API setup and testing script
4. **TLS Certificates**:
   - tls.key - Private key
   - tls.crt - Certificate
   - ca.crt - CA certificate

## OpenShift Commands

### View QueueManager Status
```bash
oc get queuemanager qmtest1 -n mqacetest1
```

### View Pods
```bash
oc get pods -n mqacetest1
```

### View Logs
```bash
oc logs qmtest1-ibm-mq-1 -n mqacetest1
```

### Execute MQSC Commands
```bash
oc exec -n mqacetest1 qmtest1-ibm-mq-1 -- bash -c "echo 'DISPLAY QLOCAL(KYLESTESTQUEUE2)' | runmqsc QMTEST1"
```

### View Routes
```bash
oc get routes -n mqacetest1
```

## Important Notes

1. **SSL Verification**: The `-k` flag in curl commands skips SSL certificate verification. For production, use proper SSL certificates.

2. **Native HA**: The queue manager is configured with 3 replicas for high availability. Only one instance is active at a time.

3. **Persistent Storage**: All queue manager data is persisted using PersistentVolumeClaims (2Gi each for queue manager, persisted data, and recovery logs).

4. **License**: Using IBM MQ Advanced for Developers (Non-Warranted) license (L-EHXT-MQCRN9) for Development use.

5. **REST API Authentication**: The REST API uses HTTP Basic Authentication. You'll need to configure users through the MQ web console or via LDAP integration.

## Troubleshooting

### Check Active Instance
```bash
oc get pods -n mqacetest1 -o wide
```
Look for the pod with READY status 1/1 - this is the active instance.

### View QueueManager Events
```bash
oc describe queuemanager qmtest1 -n mqacetest1
```

### Check Queue Status
```bash
oc exec -n mqacetest1 qmtest1-ibm-mq-1 -- bash -c "echo 'DISPLAY QLOCAL(KYLESTESTQUEUE2) ALL' | runmqsc QMTEST1"
```

## References

- [IBM MQ Operator Documentation](https://www.ibm.com/docs/en/ibm-mq/9.2.x?topic=iumorho-installing-mq-operator-using-red-hat-openshift-cli)
- [IBM MQ REST API Getting Started](https://www.ibm.com/docs/en/ibm-mq/9.4.x?topic=api-getting-started-messaging-rest)
- [IBM MQ REST API Security](https://www.ibm.com/docs/en/ibm-mq/9.3.x?topic=security-using-http-basic-authentication-rest-api)