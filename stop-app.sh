#!/bin/bash
echo "Stopping app..."
docker stop webapp redis
echo "App stopped. Data is preserved."
