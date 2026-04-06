FROM ubuntu:20.04

ENV DEBIAN_FRONTEND=noninteractive

ARG http_proxy
ARG https_proxy
ARG no_proxy
ENV http_proxy=$http_proxy
ENV https_proxy=$https_proxy
ENV no_proxy=$no_proxy
ENV GIT_SSL_NO_VERIFY=true

RUN apt-get update && apt-get install -y \
    build-essential cmake gcc g++ libbz2-dev bzip2 \
    libcurl4-openssl-dev liblzma-dev libssl-dev zlib1g-dev \
    git wget && rm -rf /var/lib/apt/lists/*

WORKDIR /opt/expansion-hunter

# 1. Copy everything (Including your modified CMakeLists.txt and the 104MB boost archive)
COPY . .

# 2. Build the project normally. CMake will now use the local Boost file!
# Using -DCMAKE_TLS_VERIFY=OFF to help the other GitHub dependencies pass the proxy
RUN mkdir -p build && cd build && \
    cmake -DSET_HTTPLIB_SSL_VERIFY=OFF -DCMAKE_TLS_VERIFY=OFF .. && \
    make

ENV PATH="/opt/expansion-hunter/build/install/bin:${PATH}"
ENTRYPOINT ["ExpansionHunter"]