FROM alpine:latest

RUN apk add --no-cache krb5-server krb5

COPY krb5.conf /etc/krb5.conf
RUN mkdir /var/log/kerberos

EXPOSE 88 749

# 1. Create DB
# 2. Create developer user
# 3. Create kafka/kafka for kafka broker
# 4. Output developer.keytab to /var/lib/kerberos (shared location)
CMD rm -rf /var/lib/kerberos/* /var/lib/krb5kdc/* && \
    printf "secret\nsecret\n" | kdb5_util create -s && \
    kadmin.local -q "addprinc -pw password developer" && \
    kadmin.local -q "ktadd -k /var/lib/kerberos/developer.keytab developer" && \
    chmod 644 /var/lib/kerberos/developer.keytab && \
    kadmin.local -q "addprinc -randkey kafka/kafka" && \
    kadmin.local -q "ktadd -k /var/lib/kerberos/kafka.keytab kafka/kafka" && \
    chmod 644 /var/lib/kerberos/kafka.keytab && \
    krb5kdc -n