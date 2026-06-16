#!/bin/bash

echo "Fixing AWS PEM file permission..."

chmod 400 $1

echo "Permission updated:"
ls -l $1
