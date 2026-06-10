#!/bin/sh

if [ -f "package.json" ]; then
    version=$(grep -o '"version": *"[^"]*"' package.json | awk -F '"' '{print $4}')
    name=$(grep -o '"name": *"[^"]*"' package.json | awk -F '"' '{print $4}')

    echo "IMAGE_NAME=$name:$version"
    echo "CONTAINER_NAME=$name"
    echo "VERSION=$version"

else
    echo "Error: No se encontró el archivo package.json en este directorio."
    return 1
fi
