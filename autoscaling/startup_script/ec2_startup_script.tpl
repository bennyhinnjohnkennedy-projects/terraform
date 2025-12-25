#!/bin/bash

## Configure cluster name using the template variable ${ecs_cluster_name}
## to let ECS service register this instance as ECS instance
echo ECS_CLUSTER='${ecs_cluster_name}' >>/etc/ecs/ecs.config

## Configure ECS Service to clean up all stopped containers inside the EC2 instance every ${ecs_agent_cleanup_wait_time}
echo 'ECS_ENGINE_TASK_CLEANUP_WAIT_DURATION=${ecs_agent_cleanup_wait_time}' >>/etc/ecs/ecs.config

## Section used to configure swap

# Swap file creation
sudo fallocate -l 32G /swapfile

# Giving read and write permission to file owner
sudo chmod 600 /swapfile

# Formatting swap file
sudo mkswap /swapfile

# Activating swap file
sudo swapon /swapfile

# Persisting swap activation to be enabled for each reboot
echo '/swapfile none swap sw 0 0' | sudo tee -a /etc/fstab
