#!/bin/bash

docker compose exec kafka sh -c 'cat <<EOF > /tmp/admin.properties
security.protocol=SASL_PLAINTEXT
sasl.mechanism=GSSAPI
sasl.kerberos.service.name=kafka
sasl.jaas.config=com.sun.security.auth.module.Krb5LoginModule required \\
    useKeyTab=true \\
    storeKey=true \\
    keyTab="/etc/kafka/secrets/kafka.keytab" \\
    principal="kafka/kafka@TEST.LOCAL";
EOF'

docker compose exec kafka kafka-topics \
  --create \
  --topic test_topic \
  --partitions 1 \
  --replication-factor 1 \
  --bootstrap-server kafka:9092 \
  --command-config /tmp/admin.properties