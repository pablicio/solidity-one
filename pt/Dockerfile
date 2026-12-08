# Solidity One: a bancada da pasta cerrado.
# Foundry 1.8.6, a estável de 21 de outubro de 2026, com
# forge, cast, anvil e chisel. A usuária clara faz os
# caminhos das mensagens saírem como /home/clara/cerrado.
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
# os compiladores: 0.8.38 da pasta nova e 0.7.6 do piloto
RUN mkdir -p /tmp/aquece/src && cd /tmp/aquece \
 && echo 'pragma solidity >=0.7.0;contract A{}' > src/A.sol \
 && for v in 0.8.38 0.7.6 0.8.39; do \
      forge build -q --use $v; done \
 && cd && rm -rf /tmp/aquece
USER root
RUN for v in 0.8.38 0.7.6 0.8.39; do \
      ln -s /home/clara/.svm/$v/solc-$v /usr/local/bin/solc-$v; \
    done
USER clara
# a forge-std da edição, para os capítulos rodarem sem rede
RUN git clone -q --depth 1 --branch v1.17.0 \
    https://github.com/foundry-rs/forge-std /home/clara/.forge-std
ENTRYPOINT []
CMD ["bash"]
