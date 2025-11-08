# Hadoop Educational Docker Image (`hadoop-image-edu`)

This Docker image provides a preconfigured single-node Hadoop 3.3.6 environment for educational purposes. 
It was created specifically for Mme Fatma Siala to simplify learning and testing Hadoop without manual setup.

---

## Features

- Based on Ubuntu 22.04
- OpenJDK 11 installed
- Hadoop 3.3.6 fully installed
- SSH preconfigured
- Single-node pseudo-distributed Hadoop setup:
  - NameNode
  - DataNode
  - SecondaryNameNode
  - ResourceManager
  - NodeManager
- Automatic startup of all Hadoop daemons inside the container

---

## Installation and Usage

### Pull the image
```bash
docker pull naneko96/hadoop-image-edu:latest
```

### Run the container
```bash
docker run -it --hostname localhost naneko96/hadoop-image-edu:latest
```

- All Hadoop daemons will start automatically.
- You will get a Bash prompt inside the container.

### Verify Hadoop daemons
Inside the container, run:
```bash
jps
```
Expected output:
```
NameNode
DataNode
SecondaryNameNode
ResourceManager
NodeManager
Jps
```

---

## Testing HDFS

Create directories and upload a test file:
```bash
hdfs dfs -mkdir /user
hdfs dfs -mkdir /user/root
hdfs dfs -put /etc/hosts /user/root/
hdfs dfs -ls /user/root
```

---

## Running a Sample MapReduce Job

```bash
hadoop jar $HADOOP_HOME/share/hadoop/mapreduce/hadoop-mapreduce-examples-3.3.6.jar pi 2 5
```
This will run a small calculation job using YARN.

---

## Configuration

- Hadoop configuration files are located at:
```
$HADOOP_HOME/etc/hadoop/
```
- JAVA_HOME is set automatically in `hadoop-env.sh`.
- All daemons run as root for simplicity in a containerized single-node environment.
- SSH is preconfigured for local use.

---

## Notes

- This image is for educational use only.
- Not intended for production.
- Image size is approximately 2–3 GB due to Ubuntu, Java, and Hadoop installation.

---

## Credits

Created for Mme Fatma Siala by naneko96.

---

## Docker Hub Usage

Pull the image:
```bash
docker pull naneko96/hadoop-image-edu:latest
```
Run it:
```bash
docker run -it --hostname localhost naneko96/hadoop-image-edu:latest
```

