# BY ADAM JEBALI
FROM ubuntu:22.04

# Environment variables
ENV HADOOP_VERSION=3.3.6
ENV JAVA_HOME=/usr/lib/jvm/java-11-openjdk-amd64
ENV HADOOP_HOME=/usr/local/hadoop
ENV PATH=$PATH:$HADOOP_HOME/bin:$HADOOP_HOME/sbin
ENV HADOOP_CONF_DIR=$HADOOP_HOME/etc/hadoop

# Install dependencies
RUN apt-get update && apt-get install -y \
    openjdk-11-jdk \
    ssh \
    pdsh \
    vim \
    wget \
    curl \
    && rm -rf /var/lib/apt/lists/*

# Download Hadoop
RUN wget https://downloads.apache.org/hadoop/common/hadoop-${HADOOP_VERSION}/hadoop-${HADOOP_VERSION}.tar.gz && \
    tar -xzf hadoop-${HADOOP_VERSION}.tar.gz -C /usr/local && \
    mv /usr/local/hadoop-${HADOOP_VERSION} ${HADOOP_HOME} && \
    rm hadoop-${HADOOP_VERSION}.tar.gz

# Copy Hadoop configuration files
COPY conf/* $HADOOP_CONF_DIR/
# Configure JAVA_HOME inside Hadoop
RUN echo "export JAVA_HOME=/usr/lib/jvm/java-11-openjdk-amd64" >> $HADOOP_HOME/etc/hadoop/hadoop-env.sh

# Configure SSH for Hadoop
RUN ssh-keygen -t rsa -P '' -f /root/.ssh/id_rsa && \
    cat /root/.ssh/id_rsa.pub >> /root/.ssh/authorized_keys && \
    chmod 0600 /root/.ssh/authorized_keys

# Create HDFS directories
RUN mkdir -p /usr/local/hadoop/hdfs/namenode /usr/local/hadoop/hdfs/datanode

# Format HDFS
RUN $HADOOP_HOME/bin/hdfs namenode -format
# Allow Hadoop to run as root (for containerized pseudo-distributed mode)
ENV HDFS_NAMENODE_USER=root
ENV HDFS_DATANODE_USER=root
ENV HDFS_SECONDARYNAMENODE_USER=root
ENV YARN_RESOURCEMANAGER_USER=root
ENV YARN_NODEMANAGER_USER=root

# Start all services when container launches
CMD service ssh start && \
    $HADOOP_HOME/sbin/hadoop-daemon.sh start namenode && \
    $HADOOP_HOME/sbin/hadoop-daemon.sh start datanode && \
    $HADOOP_HOME/sbin/hadoop-daemon.sh start secondarynamenode && \
    $HADOOP_HOME/sbin/yarn-daemon.sh start resourcemanager && \
    $HADOOP_HOME/sbin/yarn-daemon.sh start nodemanager && \
    bash

