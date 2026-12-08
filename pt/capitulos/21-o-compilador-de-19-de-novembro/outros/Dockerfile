# A bancada da pasta cerrado: Foundry 1.8.6 e os
# compiladores 0.8.38 (pasta nova) e 0.7.6 (piloto).
FROM ghcr.io/foundry-rs/foundry:v1.8.6
USER root
RUN apt-get update \
 && apt-get install -y --no-install-recommends jq \
 && rm -rf /var/lib/apt/lists/* \
 && usermod -l clara -d /home/clara -m foundry \
 && groupmod -n clara foundry
USER clara
WORKDIR /home/clara
RUN git config --global user.name "Clara" \
 && git config --global user.email "clara@cerrado.test" \
 && git config --global init.defaultBranch main
RUN mkdir -p /tmp/aquece/src && cd /tmp/aquece \
 && echo "contract A {}" > src/A.sol \
 && forge build -q --use 0.8.38 \
 && forge build -q --use 0.8.39 \
 && forge build -q --use 0.7.6 \
 && cd && rm -rf /tmp/aquece
USER root
RUN ln -s /home/clara/.svm/0.7.6/solc-0.7.6 \
      /usr/local/bin/solc-0.7.6 \
 && ln -s /home/clara/.svm/0.8.38/solc-0.8.38 \
      /usr/local/bin/solc-0.8.38 \
 && ln -s /home/clara/.svm/0.8.39/solc-0.8.39 \
      /usr/local/bin/solc-0.8.39
USER clara
ENTRYPOINT []
CMD ["bash"]
