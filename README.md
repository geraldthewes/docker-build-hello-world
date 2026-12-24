# Hello World Docker Image

This is a minimal Docker image based on Alpine Linux that runs a simple shell script to print "Hello World" to the console.

## Prerequisites

- [Docker](https://www.docker.com/) installed on your system.

## Dockerfile Overview

The Dockerfile uses the `alpine:latest` base image and creates a lightweight container that:
1. Creates a shell script (`/hello.sh`) with the command `echo "${GREETING:-Hello} ${WORLD:-World}"`.
2. Sets the script as executable.
3. Configures the script as the entrypoint to run when the container starts.

## Building the Image

1. Clone or download this repository to your local machine.
2. Navigate to the directory containing the `Dockerfile`.
3. Run the following command to build the Docker image:

   ```bash
   docker build -t hello-world .
   ```

## Running the Container

To run the container and see the "Hello World" output:

```bash
docker run --rm hello-world
```

- The `--rm` flag ensures the container is removed after it exits.
- The container will print "Hello World" to the console and then exit.

## Environment Variables

The container supports the `GREETING` and `WORLD` environment variables:
- If `GREETING` is not set, it defaults to "Hello"
- If `GREETING` is set, it will be used in place of "Hello"
- If `WORLD` is not set, it defaults to "World"
- If `WORLD` is set, it will be used in place of "World"

Example with custom GREETING value:
```bash
docker run --rm -e GREETING="Hi" hello-world
```

Expected output with the above command:
```
Hi World
```

Example with custom WORLD value:
```bash
docker run --rm -e WORLD="Universe" hello-world
```

Expected output with the above command:
```
Hello Universe
```

## Expected Output

```
Hello World
```

## Notes

- This image is intentionally minimal, using Alpine Linux to keep the size small.
- The script uses `/bin/sh` (Alpine's default shell) for compatibility, as `bash` is not included in the Alpine base image.
- If you encounter issues, ensure Docker is properly installed and you have sufficient permissions to build and run containers.

## Troubleshooting

- **Error: `exec /hello.sh: no such file or directory`**
  - Ensure the Dockerfile uses `#!/bin/sh` in the script, as Alpine does