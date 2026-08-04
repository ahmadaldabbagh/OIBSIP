#!/bin/bash
# UFW Firewall Configuration Script
sudo ufw allow ssh
sudo ufw deny http
sudo ufw allow https
sudo ufw deny 23
sudo ufw enable	