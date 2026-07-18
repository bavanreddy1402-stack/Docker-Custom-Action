FROM amazon/aws-cli:2.15.30

RUN yum install -y jq && yum clean all

COPY entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh

ENTRYPOINT ["/entrypoint.sh"]